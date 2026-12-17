cask "key" do
  version "v0.5.0"
  sha256 "c3898e6ad52fa0866b579dbff22c0f6698a7b4f57b237e32a9c4fea3237e53cb"

  url "https://github.com/tvr-works/key/releases/download/#{version}/Key-#{version}.zip"
  name "Key"
  desc "CLI password manager backed by Secure Enclave"
  homepage "https://github.com/tvr-works/key"

  livecheck do
    skip "Homebrew updates are published manually"
  end

  depends_on macos: :tahoe

  app "Key.app"
  binary "#{appdir}/Key.app/Contents/MacOS/key", target: "key"
  zsh_completion "completions/_key"

  caveats <<~EOS
    Open Key.app once after install so it can register Key Agent with macOS before you use the key CLI.
  EOS
end
