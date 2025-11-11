From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: replace `systemd` with `systemdLibs`
Date: Tue, 11 Nov 2025 22:48:05 +0000
Message-ID: <441286.r3450452398@nixpkgs.nixlore.dev>
In-Reply-To: <441286@nixpkgs.nixlore.dev>
References: <441286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441286#pullrequestreview-3450452398
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `electron_39` failure (and its dependent `netron`) is unrelated to this change here. See <https://github.com/NixOS/nixpkgs/pull/459455#issuecomment-3518742383>.

Besides that, manual testing of `chromium`, `ungoogled-chromium`, `electron_37` and `electron_38` did not reveal any obvious breakage, which is expected and good.

And of course, the VM tests for `chromium` and `ungoogled-chromium` also pass.

Merging.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441286 --skip-package ddm --skip-package sitespeed-io`
Commit: `551a4e6ad55c9b7ecbf5d3d3ac621d32eea17be2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- electron_39
- netron

  :white_check_mark: 139 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- appium-inspector
- authentik
- aws-azure-login
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- breitbandmessung
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- cherry-studio
- chromedriver
- chromium
- chromium.sandbox
- decktape
- deltachat-desktop
- drawio
- drawio-headless
- e-search
- electron (electron_38)
- electron_37
- element-desktop
- ente-desktop
- equibop
- fast-cli (nodePackages.fast-cli)
- fastmail-desktop
- fcast-receiver
- figma-linux
- flaci
- flaresolverr
- folo
- freetube
- gdlauncher-carbon
- gitify
- goofcord
- google-chat-linux
- google-lighthouse
- gotenberg
- gotenberg.hyphen
- grafana-kiosk
- gridtracker2
- headset
- heroic
- heroic-unwrapped
- html2pdf
- httptoolkit
- itch
- ivpn-ui
- jitsi-meet-electron
- joplin-desktop
- kando
- koodo-reader
- kopia-ui
- kuro
- legcord
- logseq
- marktext
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- morgen
- mqtt-explorer
- nix-tour
- nodePackages_latest.fast-cli
- obsidian
- openfortivpn-webview
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- penpot-desktop
- percollate
- pocket-casts
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- puppeteer-cli
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- r2modman
- redisinsight
- revolt-desktop
- ride
- rstudio
- rstudioWrapper
- selendroid
- selenium-server-standalone
- session-desktop
- sharedown
- shogihome
- sieve-editor-gui
- signal-desktop
- single-file-cli
- siyuan
- slacky
- splayer
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- tetrio-desktop
- thedesk
- threema-desktop
- trilium-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- undetected-chromedriver
- ungoogled-chromium
- ungoogled-chromium.sandbox
- unofficial-homestuck-collection
- vacuum-tube
- vesktop
- vhs
- voicevox
- vrcx
- vscode-extensions.yzane.markdown-pdf
- wayback
- webtorrent_desktop
- whalebird
- whatsapp-electron
- winboat
- yandex-music
- youtube-music
- ytdownloader
- ytmdesktop
- zap-chip-gui
- zepp-simulator
- zulip

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
