NUM_PRODUCTS equ 5
MAX_CART     equ 32

INPUT_LEN         equ 64
UINT_BUF_LEN      equ 10
NUM_BUF_LEN       equ 12
RECEIPT_ID_DIGITS equ 4

CENTS_PER_RM      equ 100
SERVICE_FEE_PCT   equ 6
FEE_ROUND         equ 50



section .data

intro_menu db "===================================================CLEAN & COMFORT SHOP==================================================", 10
           db "Ding dong! Welcome to Clean & Comfort, where we offer you a wide range of bathroom and toiletry products for daily usage!", 10
           db "-------------------------------------------------------------------------------------------------------------------------", 10
           db "This system is equipped with several features to provide you the best shopping experience:", 10
           db "- Browse manifold bathroom and toiletry products at your convenience.", 10
           db "- Save your favourite products to cart for checkout later.", 10
           db "- Check out your added products and make a quick payment.", 10
           db "- Keep your receipt after payment as your proof or purchase.", 10
           db "=========================================================================================================================", 10
intro_menu_len equ $ - intro_menu

ask_username_menu db 10, "======================================================PREREQUISITES======================================================", 10
             db "Before launching your shopping spree, may I know what is your full name?", 10
             db "=========================================================================================================================", 10
             db "Your name: "
ask_username_menu_len equ $ - ask_username_menu

ask_email_menu db "What is your email address?", 10
          db "=========================================================================================================================", 10
          db "Your email: "
ask_email_menu_len equ $ - ask_email_menu

main_menu db 10, 10, "==========================================PLEASE SELECT AN OPTION TO GET STARTED=========================================", 10
          db "{1} — Browse bathroom & toiletry products", 10
          db "{2} — View cart", 10
          db "{3} — Check out products", 10
          db "{0} — Exit program", 10
          db "=========================================================================================================================", 10
          db "Your Choice: "
main_menu_len equ $ - main_menu

browse_menu db 10, 10, "==============================================BATHROOM & TOILETRY PRODUCTS===============================================", 10
            db "Below are the list of products that we sell in our shop. We will add more items soon!", 10
            db "ENTER THE PRODUCT NUMBER TO VIEW THE PRODUCT AND ADD TO CART", 10
            db "-------------------------------------------------------------------------------------------------------------------------", 10
            db " {1} — Minda-Minda Toilet Paper 10 Rolls", 10
            db " {2} — Loyalty Exclusive Bathtub with Shower Head", 10
            db " {3} — Noah's Toilet Bowl with Bidet", 10
            db " {4} — Noah's Independent Bidet 20x20", 10
            db " {5} — Cermin Plus Toilet Plunger", 10
            db " {0} — Back to main menu", 10
            db "=========================================================================================================================", 10
            db "Your choice: "
browse_menu_len equ $ - browse_menu

product1_menu db 10, 10, "=======================================================PRODUCT INFO=======================================================", 10
                db "Minda-Minda Toilet Paper 10 Rolls", 10
                db "The toilet paper is made of 100% pulp wood. Each set contains 10 rolls of toilet papers, sufficiently for customers to use.", 10
                db "Price: RM10.50", 10
product1_menu_len equ $ - product1_menu

product2_menu db 10, 10, "=======================================================PRODUCT INFO=======================================================", 10
                db "Loyalty Exclusive Bathtub with Shower Head", 10
                db "This bathtub is designed with high-quality porcelain, providing a stainless steel shower head, perfect for either bathing or showering.", 10
                db "Price: RM499.90", 10
product2_menu_len equ $ - product2_menu

product3_menu db 10, 10, "=======================================================PRODUCT INFO=======================================================", 10
                db "Noah's Toilet Bowl with Bidet", 10
                db "The toilet bowl is built with an exquisite bidet for better hygiene and convenience, along with seat warmer for comfort.", 10
                db "Price: RM325.40", 10
product3_menu_len equ $ - product3_menu

product4_menu db 10, 10, "=======================================================PRODUCT INFO=======================================================", 10
                db "Noah's Independent Bidet 20x20", 10
                db "The bidet is equipped with different levels of spraying, providing comfort to deep cleaning. Also suitable to install bidet separately without needing a new toilet bowl.", 10
                db "Price: RM250.90", 10
product4_menu_len equ $ - product4_menu

product5_menu db 10, 10, "=======================================================PRODUCT INFO=======================================================", 10
                db "Cermin Plus Toilet Plunger", 10
                db "The toilet plunger can guarantee to fix all kinds of clogs, with just a single powerful push and pull. Buy it now to save the day.", 10
                db "Price: RM12.75", 10
product5_menu_len equ $ - product5_menu

buy_prod_choice_menu db "-------------------------------------------------------------------------------------------------------------------------", 10
                     db "Do you wish to add this product to cart?", 10
                     db "{1} — Yes: add product", 10
                     db "{0} — No: return to product browsing", 10
                     db "=========================================================================================================================", 10
                     db "Your choice: "
buy_prod_choice_menu_len equ $ - buy_prod_choice_menu

input_quantity_menu db "-------------------------------------------------------------------------------------------------------------------------", 10
                    db "How many items do you wish to purchase? (type '0' to cancel)", 10
                    db "=========================================================================================================================", 10
                    db "Your quantity: "
input_quantity_menu_len equ $ - input_quantity_menu

checkout_confirm_menu db 10, 10, "===============================================CHECKOUT: CONFIRM YOUR CART===============================================", 10
                      db "Do you confirm the items above and wish to proceed to payment? Changes cannot be made after confirming.", 10
                      db "{1} — Yes: proceed to payment", 10
                      db "{0} — No: return to main menu", 10
                      db "=========================================================================================================================", 10
                      db "Your choice: "
checkout_confirm_menu_len equ $ - checkout_confirm_menu

payment_options_menu db "Please select your payment method:", 10
                     db "{1} — Credit/Debit card", 10
                     db "{2} — Online banking", 10
                     db "{3} — E-wallet", 10
                     db "{4} — Cash", 10
                     db "{0} — Cancel: return to main menu", 10
                     db "=========================================================================================================================", 10
                     db "Your choice: "
payment_options_menu_len equ $ - payment_options_menu

auth_payment_menu db 10, 10, "===============================================CHECKOUT: AUTHORIZE PAYMENT===============================================", 10
                  db "Please enter your full name you have inputted earlier to sign and approve your payment", 10
                  db "=========================================================================================================================", 10
                  db "Your name: "
auth_payment_menu_len equ $ - auth_payment_menu

cash_amount_menu db 10, 10, "==================================================CHECKOUT: CASH PAYMENT=================================================", 10
                 db "Please enter the amount that you want to pay. Enter the amount without decimals.", 10
                 db "=========================================================================================================================", 10
                 db "Total amount (RM): "
cash_amount_menu_len equ $ - cash_amount_menu


thank_for_info_msg db 10, "*** Thank you for providing your name and email. You may now enjoy your shopping experience at Clean & Comfort! ***", 10
thank_for_info_msg_len equ $ - thank_for_info_msg

add_cart_success_msg db 10, "*** Product successfully added to your cart! Returning to main menu... ***", 10
add_cart_success_msg_len equ $ - add_cart_success_msg

cart_empty_msg db "Looks like your cart is empty... browse products to add items!", 10
cart_empty_msg_len equ $ - cart_empty_msg

pay_success_msg db 10, "*** Your payment is successful! Please record your receipt for reference when receiving order. Thank you for purchasing at Clean & Comfort Shop! ***", 10
pay_success_msg_len equ $ - pay_success_msg

goodbye_msg db 10, "*** Thank you for shopping at Clean & Comfort! Hope to see you again soon! Have a nice day, ",
goodbye_msg_len equ $ - goodbye_msg

goodbye_msg2 db "! ***", 10
goodbye_msg2_len equ $ - goodbye_msg2

err_not_number db 10, "!!! Invalid input: please enter a number. !!!", 10
err_not_number_len equ $ - err_not_number

err_bad_option db 10, "!!! Invalid option: that choice is not on the menu. !!!", 10
err_bad_option_len equ $ - err_bad_option

err_qty_less db 10, "!!! Invalid quantity: quantity must be at least 1. !!!", 10
err_qty_less_len equ $ - err_qty_less

err_qty_stock db 10, "!!! Invalid quantity: not enough stock available for that amount. !!!", 10
err_qty_stock_len equ $ - err_qty_stock

err_cash_amount db 10, "!!! Invalid input: please enter a whole number without decimals or RM. !!!", 10
err_cash_amount_len equ $ - err_cash_amount

err_insuff_amount db 10, "!!! Invalid amount: not enough cash for the grand total. !!!", 10
err_insuff_amount_len equ $ - err_insuff_amount

err_name_mismatch db 10, "!!! Authorization failed: your name does not match with existing name. Payment is unsuccessful. !!!", 10
err_name_mismatch_len equ $ - err_name_mismatch


cart_header db 10, 10, "=======================================================YOUR CART=========================================================", 10
cart_header_len equ $ - cart_header

checkout_header db 10, 10, "================================================CHECKOUT: CHECK YOUR CART================================================", 10
checkout_header_len equ $ - checkout_header

make_payment_header db 10, 10, "==================================================CHECKOUT: MAKE PAYMENT=================================================", 10
make_payment_header_len equ $ - make_payment_header

receipt_header db 10, 10, "==================================================YOUR PURCHASE RECEIPT==================================================", 10
receipt_header_len equ $ - receipt_header


bold_line db "=========================================================================================================================", 10
bold_line_len equ $ - bold_line

dash_line db "-------------------------------------------------------------------------------------------------------------------------", 10
dash_line_len equ $ - dash_line


stock_label db "Stock available: "
stock_label_len equ $ - stock_label

cart_dot db ". "
cart_dot_len equ $ - cart_dot

cart_price_lbl db 10, "Unit Price: RM"
cart_price_lbl_len equ $ - cart_price_lbl

cart_qty_lbl db "    | Qty: "
cart_qty_lbl_len equ $ - cart_qty_lbl

cart_total_lbl db "    | Price x Qty: RM"
cart_total_lbl_len equ $ - cart_total_lbl

cart_count_lbl db "Total products: "
cart_count_lbl_len equ $ - cart_count_lbl

cart_subtotal_lbl db "Subtotal: RM"
cart_subtotal_lbl_len equ $ - cart_subtotal_lbl

rc_id_lbl db "Receipt ID: RC"
rc_id_lbl_len equ $ - rc_id_lbl

rc_name_lbl db "Customer: "
rc_name_lbl_len equ $ - rc_name_lbl

rc_email_lbl db "Email: "
rc_email_lbl_len equ $ - rc_email_lbl

rc_fee_lbl db "Service fee (6%): RM"
rc_fee_lbl_len equ $ - rc_fee_lbl

rc_grand_lbl db "Grand total: RM"
rc_grand_lbl_len equ $ - rc_grand_lbl

rc_paid_lbl db "Total paid: RM"
rc_paid_lbl_len equ $ - rc_paid_lbl

rc_method_lbl db "Payment method: "
rc_method_lbl_len equ $ - rc_method_lbl

rc_change_lbl db "Change amount: RM"
rc_change_lbl_len equ $ - rc_change_lbl

pm_name1 db "Credit/Debit card"
pm_name1_len equ $ - pm_name1

pm_name2 db "Online banking"
pm_name2_len equ $ - pm_name2

pm_name3 db "E-wallet"
pm_name3_len equ $ - pm_name3

pm_name4 db "Cash"
pm_name4_len equ $ - pm_name4

pm_name_ptr dd 0, pm_name1, pm_name2, pm_name3, pm_name4
pm_name_len dd 0, pm_name1_len, pm_name2_len, pm_name3_len, pm_name4_len


newline db 10
newline_len equ $ - newline

dot_str db "."
dot_str_len equ $ - dot_str

zero_str db "0"
zero_str_len equ $ - zero_str


pname1 db "Minda-Minda Toilet Paper 10 Rolls"
pname1_len equ $ - pname1

pname2 db "Loyalty Exclusive Bathtub with Shower Head"
pname2_len equ $ - pname2

pname3 db "Noah's Toilet Bowl with Bidet"
pname3_len equ $ - pname3

pname4 db "Noah's Independent Bidet 20x20"
pname4_len equ $ - pname4

pname5 db "Cermin Plus Toilet Plunger"
pname5_len equ $ - pname5

pname_ptr dd 0, pname1, pname2, pname3, pname4, pname5
pname_len dd 0, pname1_len, pname2_len, pname3_len, pname4_len, pname5_len
pprice    dd 0, 1050, 49990, 32540, 25090, 1275



section .bss

user_input resb 1
username_input resb INPUT_LEN
email_input resb INPUT_LEN
auth_name_input resb INPUT_LEN

flush_char resb 1
num_buf    resb NUM_BUF_LEN
uint_buf resb UINT_BUF_LEN

product_stock resd NUM_PRODUCTS + 1
current_product resd 1

cart_id resd MAX_CART
cart_qty resd MAX_CART
cart_count resd 1

payment_method resd 1
cart_subtotal  resd 1
receipt_id     resd 1
cash_paid      resd 1



section .text
    global _start

_start:
    mov dword [product_stock + 1*4], 25
    mov dword [product_stock + 2*4], 10
    mov dword [product_stock + 3*4], 15
    mov dword [product_stock + 4*4], 20
    mov dword [product_stock + 5*4], 30

    mov eax, 4
    mov ebx, 1
    mov ecx, intro_menu
    mov edx, intro_menu_len
    int 0x80


ask_personal_details:
    mov eax, 4
    mov ebx, 1
    mov ecx, ask_username_menu
    mov edx, ask_username_menu_len
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, username_input
    mov edx, INPUT_LEN
    int 0x80

    mov ecx, username_input
    call strip_newline

    call print_dash_line

    mov eax, 4
    mov ebx, 1
    mov ecx, ask_email_menu
    mov edx, ask_email_menu_len
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, email_input
    mov edx, INPUT_LEN
    int 0x80

    mov ecx, email_input
    call strip_newline

    mov eax, 4
    mov ebx, 1
    mov ecx, thank_for_info_msg
    mov edx, thank_for_info_msg_len
    int 0x80


main_loop:
    mov eax, 4
    mov ebx, 1
    mov ecx, main_menu
    mov edx, main_menu_len
    int 0x80

    call read_int
    jc .not_num_err
    cmp al, 3
    ja .wrong_choice_err

    cmp al, 1
    je browse_products
    cmp al, 2
    je view_cart
    cmp al, 3
    je checkout_products
    cmp al, 0
    je exit_program
    jmp main_loop

.not_num_err:
    call print_not_num_err
    jmp main_loop

.wrong_choice_err:
    call print_wrong_choice_err
    jmp main_loop


browse_products:
    mov eax, 4
    mov ebx, 1
    mov ecx, browse_menu
    mov edx, browse_menu_len
    int 0x80

    call read_int
    jc .not_num_err
    cmp al, 5
    ja .wrong_choice_err

    cmp al, 1
    je show_product1
    cmp al, 2
    je show_product2
    cmp al, 3
    je show_product3
    cmp al, 4
    je show_product4
    cmp al, 5
    je show_product5
    cmp al, 0
    je main_loop

    jmp browse_products

.not_num_err:
    call print_not_num_err
    jmp browse_products

.wrong_choice_err:
    call print_wrong_choice_err
    jmp browse_products


show_product1:
    mov dword [current_product], 1
    mov eax, 4
    mov ebx, 1
    mov ecx, product1_menu
    mov edx, product1_menu_len
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, stock_label
    mov edx, stock_label_len
    int 0x80

    mov eax, [product_stock + 1*4]
    call print_uint

    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newline_len
    int 0x80

    call ask_to_buy_prod


show_product2:
    mov dword [current_product], 2
    mov eax, 4
    mov ebx, 1
    mov ecx, product2_menu
    mov edx, product2_menu_len
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, stock_label
    mov edx, stock_label_len
    int 0x80

    mov eax, [product_stock + 2*4]
    call print_uint

    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newline_len
    int 0x80

    call ask_to_buy_prod


show_product3:
    mov dword [current_product], 3
    mov eax, 4
    mov ebx, 1
    mov ecx, product3_menu
    mov edx, product3_menu_len
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, stock_label
    mov edx, stock_label_len
    int 0x80

    mov eax, [product_stock + 3*4]
    call print_uint

    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newline_len
    int 0x80

    call ask_to_buy_prod


show_product4:
    mov dword [current_product], 4
    mov eax, 4
    mov ebx, 1
    mov ecx, product4_menu
    mov edx, product4_menu_len
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, stock_label
    mov edx, stock_label_len
    int 0x80

    mov eax, [product_stock + 4*4]
    call print_uint

    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newline_len
    int 0x80

    call ask_to_buy_prod


show_product5:
    mov dword [current_product], 5
    mov eax, 4
    mov ebx, 1
    mov ecx, product5_menu
    mov edx, product5_menu_len
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, stock_label
    mov edx, stock_label_len
    int 0x80

    mov eax, [product_stock + 5*4]
    call print_uint

    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newline_len
    int 0x80

    call ask_to_buy_prod


ask_to_buy_prod:
    mov eax, 4
    mov ebx, 1
    mov ecx, buy_prod_choice_menu
    mov edx, buy_prod_choice_menu_len
    int 0x80

    call read_int
    jc .not_num_err
    cmp al, 1
    ja .wrong_choice_err

    cmp al, 1
    je ask_quantity

    cmp al, 0
    je browse_products

.not_num_err:
    call print_not_num_err
    jmp ask_to_buy_prod

.wrong_choice_err:
    call print_wrong_choice_err
    jmp ask_to_buy_prod


ask_quantity:
    mov eax, 4
    mov ebx, 1
    mov ecx, input_quantity_menu
    mov edx, input_quantity_menu_len
    int 0x80

    call read_uint
    jc .not_num_err
    cmp eax, 0
    je browse_products

    mov ebx, eax
    mov edi, [current_product]
    cmp ebx, [product_stock + edi*4]
    ja .qty_stock_err

    mov eax, edi
    call add_to_cart

    mov eax, 4
    mov ebx, 1
    mov ecx, add_cart_success_msg
    mov edx, add_cart_success_msg_len
    int 0x80
    jmp main_loop

.not_num_err:
    call print_not_num_err
    jmp ask_quantity

.qty_less_err:
    call print_qty_less_err
    jmp ask_quantity

.qty_stock_err:
    call print_qty_stock_err
    jmp ask_quantity


view_cart:
    mov eax, 4
    mov ebx, 1
    mov ecx, cart_header
    mov edx, cart_header_len
    int 0x80

    call render_cart
    call print_bold_line

    jmp main_loop


render_cart:
    cmp dword [cart_count], 0
    jne .loop_start

    mov eax, 4
    mov ebx, 1
    mov ecx, cart_empty_msg
    mov edx, cart_empty_msg_len
    int 0x80
    ret

.loop_start:
    xor esi, esi
    xor edi, edi

.loop_prod:
    mov eax, esi
    inc eax
    call print_uint
    mov eax, 4
    mov ebx, 1
    mov ecx, cart_dot
    mov edx, cart_dot_len
    int 0x80

    mov ebx, [cart_id + esi*4]
    mov eax, 4
    mov ecx, [pname_ptr + ebx*4]
    mov edx, [pname_len + ebx*4]
    mov ebx, 1
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, cart_price_lbl
    mov edx, cart_price_lbl_len
    int 0x80
    mov ebx, [cart_id + esi*4]
    mov eax, [pprice + ebx*4]
    call print_price

    mov eax, 4
    mov ebx, 1
    mov ecx, cart_qty_lbl
    mov edx, cart_qty_lbl_len
    int 0x80
    mov eax, [cart_qty + esi*4]
    call print_uint

    mov eax, 4
    mov ebx, 1
    mov ecx, cart_total_lbl
    mov edx, cart_total_lbl_len
    int 0x80
    mov ebx, [cart_id + esi*4]
    mov eax, [pprice + ebx*4]
    mov ebx, [cart_qty + esi*4]
    mul ebx
    add edi, eax
    call print_price

    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newline_len
    int 0x80

    inc esi
    cmp esi, [cart_count]
    jb .loop_prod

    mov [cart_subtotal], edi

    call print_dash_line

    mov eax, 4
    mov ebx, 1
    mov ecx, cart_count_lbl
    mov edx, cart_count_lbl_len
    int 0x80
    mov eax, [cart_count]
    call print_uint
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newline_len
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, cart_subtotal_lbl
    mov edx, cart_subtotal_lbl_len
    int 0x80
    mov eax, edi
    call print_price
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newline_len
    int 0x80
    ret


checkout_products:
    mov eax, 4
    mov ebx, 1
    mov ecx, checkout_header
    mov edx, checkout_header_len
    int 0x80

    call render_cart
    call print_bold_line

    cmp dword [cart_count], 0
    je main_loop

.ask_confirm:
    mov eax, 4
    mov ebx, 1
    mov ecx, checkout_confirm_menu
    mov edx, checkout_confirm_menu_len
    int 0x80

    call read_int
    jc .not_num_err
    cmp al, 1
    ja .wrong_choice_err

    cmp al, 1
    je make_payment
    cmp al, 0
    je main_loop

.not_num_err:
    call print_not_num_err
    jmp .ask_confirm

.wrong_choice_err:
    call print_wrong_choice_err
    jmp .ask_confirm


make_payment:
    mov eax, 4
    mov ebx, 1
    mov ecx, make_payment_header
    mov edx, make_payment_header_len
    int 0x80

    call print_payment_summary
    call print_dash_line

    mov eax, 4
    mov ebx, 1
    mov ecx, payment_options_menu
    mov edx, payment_options_menu_len
    int 0x80

    call read_int
    jc .not_num_err
    cmp al, 4
    ja .wrong_choice_err

    cmp al, 0
    je main_loop

    movzx eax, al
    mov [payment_method], eax
    cmp al, 4
    je .pay_by_cash
    jmp .auth_payment

.pay_by_cash:
    mov eax, 4
    mov ebx, 1
    mov ecx, cash_amount_menu
    mov edx, cash_amount_menu_len
    int 0x80

    call read_uint
    jc .cash_format_err

    mov ebx, CENTS_PER_RM
    mul ebx
    mov [cash_paid], eax

    call compute_grand
    cmp dword [cash_paid], eax
    jb .cash_short_err
    jmp .complete_payment

.auth_payment:
    mov eax, 4
    mov ebx, 1
    mov ecx, auth_payment_menu
    mov edx, auth_payment_menu_len
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, auth_name_input
    mov edx, INPUT_LEN
    int 0x80

    mov ecx, auth_name_input
    call strip_newline

    mov esi, username_input
    mov edi, auth_name_input
    call str_equal
    jne .name_err

.complete_payment:
    call print_receipt

    mov eax, 4
    mov ebx, 1
    mov ecx, pay_success_msg
    mov edx, pay_success_msg_len
    int 0x80

    mov dword [cart_count], 0
    jmp main_loop

.not_num_err:
    call print_not_num_err
    jmp make_payment

.wrong_choice_err:
    call print_wrong_choice_err
    jmp make_payment

.cash_format_err:
    mov eax, 4
    mov ebx, 1
    mov ecx, err_cash_amount
    mov edx, err_cash_amount_len
    int 0x80
    jmp .pay_by_cash

.cash_short_err:
    mov eax, 4
    mov ebx, 1
    mov ecx, err_insuff_amount
    mov edx, err_insuff_amount_len
    int 0x80
    jmp .pay_by_cash

.name_err:
    mov eax, 4
    mov ebx, 1
    mov ecx, err_name_mismatch
    mov edx, err_name_mismatch_len
    int 0x80
    jmp main_loop


exit_program:
    mov eax, 4
    mov ebx, 1
    mov ecx, goodbye_msg
    mov edx, goodbye_msg_len
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, username_input
    mov edx, 64
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, goodbye_msg2
    mov edx, goodbye_msg2_len
    int 0x80

    mov eax, 1
    mov ebx, 0
    int 0x80


read_int:
    mov eax, 3
    mov ebx, 0
    mov ecx, user_input
    mov edx, 1
    int 0x80

    mov byte [flush_char], 0

.flush_loop:
    cmp byte [flush_char], 10
    je .check_num
    mov eax, 3
    mov ebx, 0
    mov ecx, flush_char
    mov edx, 1
    int 0x80
    cmp eax, 0
    je .check_num
    jmp .flush_loop

.check_num:
    mov al, [user_input]
    cmp al, '0'
    jb .bad
    cmp al, '9'
    ja .bad
    sub al, '0'
    clc
    ret

.bad:
    stc
    ret


read_uint:
    xor esi, esi
    xor ecx, ecx

.read_char:
    mov eax, 3
    mov ebx, 0
    push ecx
    mov ecx, user_input
    mov edx, 1
    int 0x80
    pop ecx
    
    cmp eax, 0
    je .finish

    mov bl, [user_input]
    cmp bl, 10
    je .finish
    cmp bl, '0'
    jb .bad
    cmp bl, '9'
    ja .bad

    movzx eax, bl
    sub eax, '0'
    imul esi, esi, 10
    add esi, eax
    inc ecx
    jmp .read_char

.finish:
    test ecx, ecx
    jz .bad
    mov eax, esi
    clc
    ret

.bad:
    cmp byte [user_input], 10
    je .fail

.flush:
    mov eax, 3
    mov ebx, 0
    mov ecx, user_input
    mov edx, 1
    int 0x80

    cmp eax, 0
    je .fail
    cmp byte [user_input], 10
    jne .flush

.fail:
    stc
    ret


print_not_num_err:
    mov eax, 4
    mov ebx, 1
    mov ecx, err_not_number
    mov edx, err_not_number_len
    int 0x80
    ret


print_wrong_choice_err:
    mov eax, 4
    mov ebx, 1
    mov ecx, err_bad_option
    mov edx, err_bad_option_len
    int 0x80
    ret


print_qty_less_err:
    mov eax, 4
    mov ebx, 1
    mov ecx, err_qty_less
    mov edx, err_qty_less_len
    int 0x80
    ret


print_qty_stock_err:
    mov eax, 4
    mov ebx, 1
    mov ecx, err_qty_stock
    mov edx, err_qty_stock_len
    int 0x80
    ret


print_nl:
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, newline_len
    int 0x80
    ret


print_bold_line:
    mov eax, 4
    mov ebx, 1
    mov ecx, bold_line
    mov edx, bold_line_len
    int 0x80
    ret


print_dash_line:
    mov eax, 4
    mov ebx, 1
    mov ecx, dash_line
    mov edx, dash_line_len
    int 0x80
    ret


print_cstr:
    mov edx, 0
.len:
    cmp byte [esi + edx], 0
    je .write
    inc edx
    jmp .len
.write:
    mov ecx, esi
    mov eax, 4
    mov ebx, 1
    int 0x80
    ret

print_uint:
    mov ecx, uint_buf + UINT_BUF_LEN
    mov ebx, 10

.next_digit:
    xor edx, edx
    div ebx
    add dl, '0'
    dec ecx
    mov [ecx], dl
    test eax, eax
    jnz .next_digit

    mov edx, uint_buf + UINT_BUF_LEN
    sub edx, ecx
    mov eax, 4
    mov ebx, 1
    int 0x80
    ret


print_uint4:
    mov ecx, uint_buf + RECEIPT_ID_DIGITS
    mov ebx, 10
    mov edx, RECEIPT_ID_DIGITS

.pad_digit:
    push edx
    xor edx, edx
    div ebx
    add dl, '0'
    dec ecx
    mov [ecx], dl
    pop edx
    dec edx
    jnz .pad_digit

    mov ecx, uint_buf
    mov edx, RECEIPT_ID_DIGITS
    mov eax, 4
    mov ebx, 1
    int 0x80
    ret


print_price:
    xor edx, edx
    mov ebx, CENTS_PER_RM
    div ebx
    push edx
    call print_uint
    
    mov eax, 4
    mov ebx, 1
    mov ecx, dot_str
    mov edx, dot_str_len
    int 0x80

    pop edx
    cmp edx, 10
    jae .two
    push edx

    mov eax, 4
    mov ebx, 1
    mov ecx, zero_str
    mov edx, zero_str_len
    int 0x80

    pop edx

.two:
    mov eax, edx
    call print_uint
    ret


print_payment_summary:
    xor esi, esi
    xor ecx, ecx
.sum:
    cmp ecx, [cart_count]
    jae .done_sum
    mov eax, [cart_id + ecx*4]
    mov eax, [pprice + eax*4]
    mov edx, [cart_qty + ecx*4]
    mul edx
    add esi, eax
    inc ecx
    jmp .sum
.done_sum:
    mov [cart_subtotal], esi

    mov eax, 4
    mov ebx, 1
    mov ecx, cart_subtotal_lbl
    mov edx, cart_subtotal_lbl_len
    int 0x80
    mov eax, esi
    call print_price
    call print_nl

    mov eax, esi
    mov ebx, SERVICE_FEE_PCT
    mul ebx
    add eax, FEE_ROUND
    adc edx, 0
    mov ebx, CENTS_PER_RM
    div ebx
    mov edi, eax

    mov eax, 4
    mov ebx, 1
    mov ecx, rc_fee_lbl
    mov edx, rc_fee_lbl_len
    int 0x80
    mov eax, edi
    call print_price
    call print_nl

    mov eax, 4
    mov ebx, 1
    mov ecx, rc_grand_lbl
    mov edx, rc_grand_lbl_len
    int 0x80
    mov eax, esi
    add eax, edi
    call print_price
    call print_nl
    ret


print_receipt:
    inc dword [receipt_id]

    mov eax, 4
    mov ebx, 1
    mov ecx, receipt_header
    mov edx, receipt_header_len
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, rc_id_lbl
    mov edx, rc_id_lbl_len
    int 0x80
    mov eax, [receipt_id]
    call print_uint4
    call print_nl

    mov eax, 4
    mov ebx, 1
    mov ecx, rc_name_lbl
    mov edx, rc_name_lbl_len
    int 0x80
    mov esi, username_input
    call print_cstr
    call print_nl

    mov eax, 4
    mov ebx, 1
    mov ecx, rc_email_lbl
    mov edx, rc_email_lbl_len
    int 0x80
    mov esi, email_input
    call print_cstr
    call print_nl

    call print_dash_line

    call render_cart
    call print_dash_line

    call print_payment_summary

    mov eax, 4
    mov ebx, 1
    mov ecx, rc_paid_lbl
    mov edx, rc_paid_lbl_len
    int 0x80
    call compute_grand
    cmp dword [payment_method], 4
    jne .print_paid
    mov eax, [cash_paid]

.print_paid:
    call print_price
    call print_nl

    mov eax, 4
    mov ebx, 1
    mov ecx, rc_method_lbl
    mov edx, rc_method_lbl_len
    int 0x80
    mov ebx, [payment_method]
    mov eax, 4
    mov ecx, [pm_name_ptr + ebx*4]
    mov edx, [pm_name_len + ebx*4]
    mov ebx, 1
    int 0x80
    call print_nl

    cmp dword [payment_method], 4
    jne print_bold_line
    mov eax, 4
    mov ebx, 1
    mov ecx, rc_change_lbl
    mov edx, rc_change_lbl_len
    int 0x80
    call compute_grand
    mov ebx, eax
    mov eax, [cash_paid]
    sub eax, ebx
    call print_price
    call print_nl

    call print_bold_line
    ret


str_equal:
    mov al, [esi]
    mov bl, [edi]
    cmp al, bl
    jne .ret
    test al, al
    jz .ret
    inc esi
    inc edi
    jmp str_equal
.ret:
    ret


strip_newline:
    test eax, eax
    jz .done
    cmp byte [ecx + eax - 1], 10
    jne .done
    mov byte [ecx + eax - 1], 0
.done:
    ret


add_to_cart:
    mov ecx, [cart_count]
    mov [cart_id + ecx*4], eax
    mov [cart_qty + ecx*4], ebx
    inc ecx
    mov [cart_count], ecx

    sub [product_stock + eax*4], ebx
    ret


compute_grand:
    xor esi, esi
    xor ecx, ecx
.sum:
    cmp ecx, [cart_count]
    jae .fee
    mov eax, [cart_id + ecx*4]
    mov eax, [pprice + eax*4]
    mov edx, [cart_qty + ecx*4]
    push ecx
    mul edx
    pop ecx
    add esi, eax
    inc ecx
    jmp .sum
.fee:
    mov eax, esi
    mov ebx, SERVICE_FEE_PCT
    mul ebx
    add eax, FEE_ROUND
    adc edx, 0
    mov ebx, CENTS_PER_RM
    div ebx
    add eax, esi
    ret
