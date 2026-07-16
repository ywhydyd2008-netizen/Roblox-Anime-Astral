-- ==========================================
-- SCRIPT TỐI ƯU HÓA HOẠT ĐỘNG HINA HUB
-- Tác giả: Kiana (Roblox-Anime-Astral)
-- ==========================================

-- 1. Giải phóng bộ nhớ RAM liên tục (Tránh tràn RAM gây văng game khi treo lâu)
spawn(function()
    while task.wait(15) do
        collectgarbage("collect")
        setfpscap(60) -- Giới hạn FPS ở mức ổn định để máy không bị nóng
    end
end)

-- 2. Tính năng chống bị Kick do treo máy (Anti-AFK)
local VirtualUser = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- 3. Khởi chạy Hina Hub với kết nối đã được tối ưu
task.wait(1)
loadstring(game:HttpGet("https://raw.githubusercontent.com/Threeeps/acc/refs/heads/main/HINAHUB"))()
