*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}            https://chiangmuan.igovapp.com/
${BROWSER}        chrome
${WELCOME_TEXT}   ยินดีต้อนรับ

*** Test Cases ***
F01.2_Login_Test
    [Documentation]    ทดสอบการล็อกอินจนถึงหน้ายินดีต้อนรับ และแสดงว่าสำเร็จ
    
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    15s

    # คลิกเข้าสู่ระบบ
    Wait Until Element Is Visible    xpath=//*[contains(text(),'เข้าสู่ระบบ')]
    Click Element    xpath=//*[contains(text(),'เข้าสู่ระบบ')]

    # คลิกปุ่ม LINE
    Wait Until Element Is Visible    xpath=//a[contains(@href,'line')]
    Click Element    xpath=//a[contains(@href,'line')]

    # รอ redirect ไป LINE ก่อน (กัน fail)
    Wait Until Location Contains    line    20s

    # รอ user scan QR
    Wait Until Page Contains    ${WELCOME_TEXT}    120s

    # ตรวจสอบว่า login สำเร็จ
    Page Should Contain    ${WELCOME_TEXT}    message=Login Success

    Log To Console    ===== LOGIN SUCCESS =====

    [Teardown]    Close Browser
