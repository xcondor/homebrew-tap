cask "zshrc-manager" do
  version "1.0.0-b21"
  sha256 "e037ba296a27cc23e57aa0add0a4b134e65e909e2393082785f68ed74d07e02e"

  url "https://download.maczsh.com/ZshrcManager-v#{version}.dmg"
  name "Zshrc Manager"
  desc "Native macOS control center to audit, speed up, and manage your Zsh workflow"
  homepage "https://maczsh.com/"

  depends_on macos: ">= :monterey"

  app "ZshrcManager.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/ZshrcManager.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.xingyc.zshrc-manager.plist",
    "~/Library/Application Support/ZshrcManager",
  ]
end
