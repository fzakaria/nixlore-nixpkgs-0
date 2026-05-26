From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] electron_{40,41,42}: updates
Date: Tue, 26 May 2026 18:17:44 +0000
Message-ID: <522548.c4547297835@nixpkgs.nixlore.dev>
In-Reply-To: <522548@nixpkgs.nixlore.dev>
References: <522548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522548#issuecomment-4547297835
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522548`
Commit: `401586866891a9e2d8b8a5984c71e7f001da86b5`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- redisinsight

  :x: 3 packages failed to build:

- ddm
- sieve-editor-gui
- silverfort-client

  :white_check_mark: 138 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- aonsoku
- appium-inspector
- awakened-poe-trade
- bilibili
- bitwarden-directory-connector
- blockbench
- breitbandmessung
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- cheating-daddy
- cherry-studio
- deezer-desktop
- deltachat-desktop
- drawio
- drawio-headless
- electron (electron_41)
- electron-bin (electron_41-bin)
- electron-chromedriver (electron-chromedriver_41)
- electron-chromedriver_40
- electron-chromedriver_42
- electron-fiddle
- electron_40
- electron_40-bin
- electron_42
- electron_42-bin
- element-desktop
- ente-desktop
- equibop
- expresslrs-configurator
- fastmail-desktop
- fcast-receiver
- figma-linux
- filen-desktop
- flaci
- folo
- freetube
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
- inav-configurator
- isabelle
- isabelle-components.isabelle-linter
- itch
- ivette
- ivpn-ui
- jitsi-meet-electron
- joplin-desktop
- kando
- kopia-ui
- kuro
- legcord
- lx-music-desktop
- marktext
- mattermost-desktop
- morgen
- mqtt-explorer
- musicfree-desktop
- nix-tour
- obsidian
- opencode-desktop
- openfortivpn-webview
- openscreen
- pandoc-drawio-filter
- pear-desktop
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
- repath-studio
- revolt-desktop
- ride
- rocketchat-desktop
- rstudio
- rstudioWrapper
- session-desktop
- sharedown
- shogihome
- signal-desktop
- siyuan
- slacky
- solidtime-desktop
- sparkle
- standardnotes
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
- vesktop
- vikunja-desktop
- voicevox
- webcord
- webcord-vencord
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- winboat
- wire-desktop
- yandex-music
- ytdownloader
- ytmdesktop
- z-library-desktop
- zap-chip-gui
- zepp-simulator

---

sieve-editor-gui
<pre>npm error     Include the workspace root when workspaces are enabled for a command.
npm error
npm error   --install-links
npm error     When set file: protocol dependencies will be packed and installed as
npm error
npm error
npm error aliases: clean-install, ic, install-clean, isntall-clean
npm error
npm error Run &quot;npm help ci&quot; for more info
npm error Log files were not written due to an error writing to the directory: /nix/store/5i2nkf2xjpzf6cwll8ik5h78spc8cry4-sieve-editor-gui-0.6.1-unstable-2025-03-12-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
