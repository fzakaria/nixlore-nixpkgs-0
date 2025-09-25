From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] chromium: fix xlst rendering on `release-25.05`
Date: Thu, 25 Sep 2025 20:45:59 +0000
Message-ID: <445642.r3269418881@nixpkgs.nixlore.dev>
In-Reply-To: <445642@nixpkgs.nixlore.dev>
References: <445642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445642#pullrequestreview-3269418881
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(This took longer than I would have liked because of multiple build invalidations and issues with my build infra.)

At any rate, I manually tested `chromium`, `ungoogled-chromium`, `electron_35`, `electron_36`, `electron_37`, `electron_38` and `element-desktop`.
```bash
# nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/rvrcgf766i4h7g30ldqkpbya3z4aa5dd-vm-test-run-chromium-stable
/nix/store/1w853mk251g6im5y0rp4dbf959z5m341-vm-test-run-chromium-ungoogled
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445642`
Commit: `2e91ca96aaadcefbc56187d02d89c56a568f6eb9`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :x: 1 package failed to build:

- ddm

  :white_check_mark: 137 packages built:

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
- electron (electron_35)
- electron_36
- electron_37
- electron_38
- element-desktop
- ente-desktop
- equibop
- fast-cli (nodePackages.fast-cli)
- fcast-receiver
- feishin
- flaci
- flaresolverr
- follow
- freetube
- gdlauncher-carbon
- gfn-electron
- gitify
- goofcord
- google-chat-linux
- google-lighthouse
- gotenberg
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
- sharedown
- shogihome
- sieve-editor-gui
- signal-desktop
- single-file-cli
- sitespeed-io
- siyuan
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- tetrio-desktop
- thedesk
- threema-desktop
- trilium-next-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- undetected-chromedriver
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vesktop
- vhs
- vieb
- voicevox
- vrcx
- vscode-extensions.yzane.markdown-pdf
- wayback
- webcord
- webcord-vencord
- webtorrent_desktop
- whalebird
- yandex-music
- youtube-music
- ytdownloader
- ytmdesktop
- zap-chip-gui
- zepp-simulator
- zulip

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
