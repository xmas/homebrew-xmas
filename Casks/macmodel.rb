cask "macmodel" do
  version "0.1.0"
  sha256 "3ecfb516e8232e4a408dc06fff6c1fb63bdf7d6f3db8f6a5f6da40238ad0db36"

  url "https://github.com/xmas/homebrew-xmas/releases/download/macmodel-v#{version}/macmodel-#{version}.dmg"
  name "macmodel"
  desc "Serves the Mac's own on-device model over the Ollama, OpenAI and Anthropic APIs"
  homepage "https://github.com/xmas/homebrew-xmas"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  binary "macmodel"
  binary "macmodel", target: "macfree"

  uninstall launchctl: "dev.macmodel.server"

  caveats <<~EOS
    macmodel needs Apple Intelligence turned on (System Settings › Apple Intelligence & Siri).

      macmodel status      is the model there?
      macmodel serve       http://127.0.0.1:11435 — Ollama's API, OpenAI's (/v1) and Anthropic's
      macmodel install     serve from login on (a LaunchAgent)
      macfree              FreeHand, an agent in the terminal, on this model
      macfree --sbx        the same, its commands run in a Docker sandbox (needs sbx)
  EOS
end
