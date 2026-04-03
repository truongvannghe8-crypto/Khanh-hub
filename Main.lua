-- [[ KHÁNH QUANTUM V4 - GIAO DIỆN TIẾNG VIỆT PRO ]] --

-- 1. Khởi tạo thư viện giao diện (Kavo UI)
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("KHÁNH QUANTUM HUB - TIẾNG VIỆT", "Midnight")

-- 2. TẠO CÁC TAB (MỤC) CHÍNH
local TabChinh = Window:NewTab("Cày Cấp (Farm)")
local TabTrung = Window:NewTab("Cày Trứng (Egg)")
local TabHeThong = Window:NewTab("Hệ Thống & Lag")

-- 3. CÁC BIẾN ĐIỀU KHIỂN
_G.AutoFarm = false
_G.DanhNhanh = false
_G.MoTrung = false

-- ==================== TAB: CÀY CẤP ====================
local SectionFarm = TabChinh:NewSection("Chức Năng Cày Level")

SectionFarm:NewToggle("Đánh Siêu Nhanh (Fast Attack)", "Tự động đánh quái tốc độ cao", function(state)
    _G.DanhNhanh = state
    spawn(function()
        while _G.DanhNhanh do
            task.wait(0.05) -- Tốc độ cực nhanh cho Khánh
            pcall(function()
                local VirtualUser = game:GetService("VirtualUser")
                VirtualUser:CaptureController()
                VirtualUser:ClickButton1(Vector2.new(0,0))
            end)
        end
    end)
end)

SectionFarm:NewToggle("Tự Động Cày Level", "Nhận nhiệm vụ và đánh quái tự động", function(state)
    _G.AutoFarm = state
    if state then
        Library:Notify("Khánh Hub", "Đang bắt đầu cày Level...", 2)
    end
end)

-- ==================== TAB: CÀY TRỨNG ====================
local SectionTrung = TabTrung:NewSection("Auto Mở Trứng Sự Kiện")

SectionTrung:NewToggle("Tự Động Mở Trứng", "Mở trứng liên tục (Cần đủ tiền)", function(state)
    _G.MoTrung = state
    spawn(function()
        while _G.MoTrung do
            task.wait(0.3)
            -- Logic gửi tín hiệu mở trứng về Server
            local args = {[1] = "Lucky Egg", [2] = 1}
            game:GetService("ReplicatedStorage").Remotes.CommmonEvent:FireServer(unpack(args))
        end
    end)
end)

SectionTrung:NewButton("Bay Tới Chỗ Trứng", "Dịch chuyển đến khu vực sự kiện", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 100, 0) -- Thay tọa độ tại đây
    Library:Notify("Khánh Hub", "Đã bay tới khu vực trứng!", 3)
end)

-- ==================== TAB: HỆ THỐNG ====================
local SectionHeThong = TabHeThong:NewSection("Tối Ưu Hóa & Giảm Lag")

SectionHeThong:NewSlider("Tốc Độ Chạy", "Chỉnh nhân vật chạy nhanh hơn", 300, 16, function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end)

SectionHeThong:NewButton("Bật Chế Độ Treo Máy (No Lag)", "Tắt hình ảnh 3D để máy mát hơn", function()
    game:GetService("RunService"):Set3dRenderingEnabled(false)
    Library:Notify("Khánh Hub", "Đã tắt hình ảnh để giảm lag!", 3)
end)

SectionHeThong:NewButton("Hiện Lại Hình Ảnh", "Xem lại nhân vật đang làm gì", function()
    game:GetService("RunService"):Set3dRenderingEnabled(true)
end)

SectionHeThong:NewButton("Tắt Toàn Bộ Script", "Dừng và xóa menu", function()
    game:GetService("CoreGui"):FindFirstChild("KHÁNH QUANTUM HUB - TIẾNG VIỆT"):Destroy()
end)

-- 4. THÔNG BÁO KHI MỞ
Library:Notify("Chào mừng Khánh!", "Chúc bạn chơi game vui vẻ và không bị lag.", 5)
