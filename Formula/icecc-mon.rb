class IceccMon < Formula
  desc "Lightweight TUI monitor for icecc distributed compilation"
  homepage "https://github.com/timblechmann/icecc-mon-rs"
  url "https://github.com/timblechmann/icecc-mon-rs/archive/refs/tags/v0.1.8.tar.gz"
  sha256 "5e10f9c0e00f9ce2290131fdf14ef15736234ae253804bcc45789430c0db9f4b"
  license "GPL-2.0-only"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system bin/"icecc-mon", "--help"
  end
end
