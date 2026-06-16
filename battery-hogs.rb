class BatteryHogs < Formula
  desc "Rank apps/processes by battery-draining activity on macOS"
  homepage "https://github.com/zezzzz11/battery-hogs"
  url "https://github.com/zezzzz11/battery-hogs/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "4e65483505a4b68d6c2e9c0e887a177e6ce78b2f57fb261a6d0b645584850319"
  license "MIT"

  depends_on "bash"

  def install
    bin.install "bin/battery-hogs"
    bin.install "bin/battery-hogs-tui.py"
  end

  test do
    assert_match "battery-hogs", shell_output("#{bin}/battery-hogs -h")
  end
end
