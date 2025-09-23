From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix xlst rendering on `release-25.05`
Date: Tue, 23 Sep 2025 21:07:27 +0000
Message-ID: <445376.c3325553989@nixpkgs.nixlore.dev>
In-Reply-To: <445376@nixpkgs.nixlore.dev>
References: <445376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445376#issuecomment-3325553989
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested `chromium`, `ungoogled-chromium`, `electron_36`, `electron` (`electron_37`), `electron_38` and `element-desktop` with no issues.

~~~bash
# nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/500c123v7nsf0k2khs1f61qab06sapva-vm-test-run-chromium-stable
/nix/store/lpky5r06p6si583zn2fziyysb65qgqbd-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445376`
Commit: `0d83bf0db367edb3d4df1dc0dbeb5168acbd166a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- authentik
- ddm

  :white_check_mark: 138 packages built:

- affine-bin
- antares
- antimatter-dimensions
- anytype
- appium-inspector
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
- electron (electron_37)
- electron-fiddle
- electron_36
- electron_38
- element-desktop
- ente-desktop
- equibop
- fast-cli (nodePackages.fast-cli)
- fcast-receiver
- feishin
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
- lx-music-desktop
- marktext
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- morgen
- mqtt-explorer
- netron
- nix-tour
- nodePackages_latest.fast-cli
- obsidian
- openfortivpn-webview
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- penpot-desktop
- percollate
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
- sharedown
- shogihome
- sieve-editor-gui
- signal-desktop
- single-file-cli
- sitespeed-io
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
- vacuum-tube
- vesktop
- vhs
- voicevox
- vrcx
- vscode-extensions.yzane.markdown-pdf
- wayback
- webcord
- webcord-vencord
- webtorrent_desktop
- whalebird
- whatsapp-electron
- yandex-music
- youtube-music
- ytdownloader
- ytmdesktop
- zap-chip-gui
- zepp-simulator
- zulip
