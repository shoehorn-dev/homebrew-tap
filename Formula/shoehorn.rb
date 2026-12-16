class Shoehorn < Formula
  desc "CLI for the Shoehorn Intelligent Developer Platform"
  homepage "https://github.com/shoehorn-dev/shoehorn-cli"
  version "0.5.000"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shoehorn-dev/shoehorn-cli/releases/download/v0.5.000/shoehorn_darwin_arm64.tar.gz"
      sha256 "05fae8828f25feb4069e363f87f37b90e6aa13f0e3b5dd2155d0301e87dd7476"
    else
      url "https://github.com/shoehorn-dev/shoehorn-cli/releases/download/v0.5.000/shoehorn_darwin_amd64.tar.gz"
      sha256 "2451522d5d3d0563dfaf557040d030d430f4b45ee6f7ecb8cb908f4d01aa1fd4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/shoehorn-dev/shoehorn-cli/releases/download/v0.5.000/shoehorn_linux_arm64.tar.gz"
      sha256 "c5b39cce74d4c1863f83e993ebe45e9e58bae10064d4df103f4c7ba98b52103d"
    else
      url "https://github.com/shoehorn-dev/shoehorn-cli/releases/download/v0.5.000/shoehorn_linux_amd64.tar.gz"
      sha256 "2c99c4210f5e2f4411433e6beff9cb312da3465408cf8d4b9ddabc89f7b0b200"
    end
  end

  def install
    bin.install "shoehorn"
  end

  test do
    assert_match "Shoehorn CLI", shell_output("#{bin}/shoehorn version")
  end
end
