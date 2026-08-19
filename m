From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron{,-bin,-chromedriver}: 41 -> 43
Date: Wed, 19 Aug 2026 20:14:26 +0000
Message-ID: <545971.c5347478507@nixpkgs.nixlore.dev>
In-Reply-To: <545971@nixpkgs.nixlore.dev>
References: <545971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545971#issuecomment-5347478507
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545971`
Commit: `e7483245d2b2cd0d87abab05cebb75a8d8484750`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- anytype
- ddm
- fastmail-desktop
- session-desktop
- sharedown
- silverfort-client
- voicevox
- ytdownloader

  :white_check_mark: 97 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- aonsoku
- awakened-poe-trade
- bilibili
- bitfocus-companion
- bitwarden-directory-connector
- blockbench
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- cheating-daddy
- deezer-desktop
- dopamine
- drawio
- drawio-headless
- electron-fiddle
- expresslrs-configurator
- fcast-receiver
- figma-linux
- filen-desktop
- flaci
- folia-major
- folo
- frama-c-gui
- freetube
- gdlauncher-carbon
- github-desktop
- goofcord
- google-chat-linux
- graphest
- gridtracker2
- headlamp
- headset
- heroic
- heroic-unwrapped
- inav-configurator
- isabelle
- isabelle-components.isabelle-linter
- itch
- ivpn-ui
- joplin-desktop
- kando
- kopia-ui
- kuro
- marktext
- morgen
- mqtt-explorer
- mullvad-vpn
- nix-tour
- obsidian
- openfortivpn-webview
- pandoc-drawio-filter
- pritunl-client
- proton-pass
- protonmail-desktop
- pvzge
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- r2modman
- raindrop
- repath-studio
- revolt-desktop
- ride
- sieve-editor-gui
- siyuan
- slacky
- slimevr
- sparkle
- standardnotes
- stretchly
- sylk
- terra-station
- tetrio-desktop
- thorium-reader
- threema-desktop
- tlaps
- twinejs
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- vikunja-desktop
- waypaper-engine
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- wire-desktop
- yandex-music
- ytmdesktop
- z-library-desktop
- zepp-simulator

---

session-desktop
<pre>Progress: resolved 1254, reused 0, downloaded 0, added 0
Progress: resolved 1254, reused 1196, downloaded 0, added 0
Progress: resolved 1254, reused 1252, downloaded 0, added 0
Progress: resolved 1254, reused 1253, downloaded 0, added 0
 ERR_PNPM_MISSING_TARBALL_INTEGRITY  Cannot install package &quot;@emoji-mart/data@https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-data-v1.2.1.tgz&quot;: its lockfile entry has no &quot;integrity&quot; field, so pnpm cannot verify the downloaded tarball.

The lockfile may be corrupted or have been tampered with. Restore it from a trusted source, or delete it and re-run installation without --frozen-lockfile to regenerate.
Progress: resolved 1254, reused 1253, downloaded 0, added 0
Progress: resolved 1254, reused 1254, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.5&#x27;
</pre>
