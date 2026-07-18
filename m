From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron_43: init at 43.1.0, electron-{bin,chromedriver}: drop x86_64-darwin support
Date: Sat, 18 Jul 2026 04:06:36 +0000
Message-ID: <537831.c5009836284@nixpkgs.nixlore.dev>
In-Reply-To: <537831@nixpkgs.nixlore.dev>
References: <537831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537831#issuecomment-5009836284
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537831`
Commit: `c636aab378b3b55acba6e03929f60c36e4e297db`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- aonsoku

  :x: 4 packages failed to build:

- ddm
- session-desktop
- silverfort-client
- voicevox

  :white_check_mark: 148 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- appium-inspector
- awakened-poe-trade
- bilibili
- bitfocus-companion
- bitwarden-directory-connector
- blockbench
- breaktimer
- breitbandmessung
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- cheating-daddy
- deezer-desktop
- deltachat-desktop
- dopamine
- drawio
- drawio-headless
- electron (electron_41)
- electron-chromedriver_43
- electron-fiddle
- electron_42
- electron_43
- electron_43-bin
- element-desktop
- ente-desktop
- equibop
- expresslrs-configurator
- fastmail-desktop
- fcast-receiver
- feishin
- figma-linux
- filen-desktop
- flaci
- folia-major
- folo
- freetube
- gclient2nix
- gdlauncher-carbon
- github-desktop
- gitify
- goofcord
- google-chat-linux
- graphest
- gridtracker2
- headlamp
- headset
- heroic
- heroic-unwrapped
- httptoolkit
- inav-configurator
- isabelle
- isabelle-components.isabelle-linter
- itch
- ivette
- ivpn-ui
- jitsi-meet-electron
- joplin-desktop
- kando
- koodo-reader
- kopia-ui
- kuro
- legcord
- losslesscut
- lx-music-desktop
- mailspring
- marktext
- mattermost-desktop
- morgen
- mqtt-explorer
- musicfree-desktop
- netron
- nix-tour
- obsidian
- opencode-desktop
- openfortivpn-webview
- openscreen
- pandoc-drawio-filter
- pear-desktop
- penpot-desktop
- picgo
- pocket-casts
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- pvzge
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- r2modman
- redisinsight
- repath-studio
- revolt-desktop
- ride
- rocketchat-desktop
- rstudio
- rstudioWrapper
- sharedown
- shiru
- shogihome
- sieve-editor-gui
- signal-desktop
- siyuan
- slacky
- slimevr
- solidtime-desktop
- sparkle
- splayer
- standardnotes
- stoat-desktop
- stretchly
- super-productivity
- sylk
- t3code
- teams-for-linux
- terra-station
- tetrio-desktop
- thorium-reader
- threema-desktop
- tlaps
- trilium-desktop
- twinejs
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- vikunja-desktop
- vrcx
- webcord
- webcord-vencord
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- wire-desktop
- yandex-music
- ytdownloader
- ytmdesktop
- z-library-desktop
- zennotes-desktop
- zepp-simulator
- zulip

---

session-desktop
<pre>Progress: resolved 1254, reused 286, downloaded 0, added 0
Progress: resolved 1254, reused 537, downloaded 0, added 0
Progress: resolved 1254, reused 1009, downloaded 0, added 0
Progress: resolved 1254, reused 1253, downloaded 0, added 0
Progress: resolved 1254, reused 1254, downloaded 0, added 0
 ERR_PNPM_MISSING_TARBALL_INTEGRITY  Cannot install package &quot;@emoji-mart/data@https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-data-v1.2.1.tgz&quot;: its lockfile entry has no &quot;integrity&quot; field, so pnpm cannot verify the downloaded tarball.

The lockfile may be corrupted or have been tampered with. Restore it from a trusted source, or delete it and re-run installation without --frozen-lockfile to regenerate.
Progress: resolved 1254, reused 1254, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.5&#x27;
</pre>
