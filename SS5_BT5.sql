-- Giai pháp kiến trúc
-- Trong SQL, để rẽ nhánh logic và tạo ra một cột ảo ngay trong quá trình SELECT, ta sử dụng CASE WHEN. Đây là công cụ mạnh mẽ cho phép định nghĩa điều kiện và gán giá trị tương ứng cho từng trường hợp.
-- CASE WHEN: Dùng để phân loại dữ liệu theo điều kiện.
-- AS: Đặt tên cho cột ảo mới (Xep_Hang).
-- Xử lý ngoại lệ (NULL)
-- Nếu total_orders là NULL, ta cần phân biệt rõ để không gán nhãn sai.
-- Giải pháp: thêm một nhánh riêng trong CASE để xử lý NULL. 
-- Ví dụ: gán 'Chưa có đơn hàng' hoặc 'Mới'.
-- Điều này giúp báo cáo không bị lỗi và Marketing có thể tùy chỉnh email cho nhóm khách hàng mới đăng ký.
SELECT 
    Ten_Khach_Hang,
    CASE 
        WHEN total_orders IS NULL THEN 'Chưa có đơn hàng'
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        WHEN total_orders < 100 THEN 'Bạc'
    END AS Xep_Hang
FROM Users;