From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron-{source,bin,chromedriver}: updates
Date: Fri, 21 Nov 2025 16:12:54 +0000
Message-ID: <463431.c3563718022@nixpkgs.nixlore.dev>
In-Reply-To: <463431@nixpkgs.nixlore.dev>
References: <463431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463431#issuecomment-3563718022
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463431`
Commit: `0e3cde14b527357922b6806d6bf88bf5397c9de1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ddm
- winboat

  :white_check_mark: 122 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- appium-inspector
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
- deltachat-desktop
- drawio
- drawio-headless
- e-search
- electron (electron_38)
- electron-bin (electron_38-bin)
- electron-chromedriver (electron-chromedriver_38)
- electron-chromedriver_37
- electron-chromedriver_39
- electron_37
- electron_37-bin
- electron_39
- electron_39-bin
- element-desktop
- ente-desktop
- equibop
- fastmail-desktop
- fcast-receiver
- feishin
- figma-linux
- flaci
- folo
- freetube
- gdlauncher-carbon
- gitify
- goofcord
- google-chat-linux
- gridtracker2
- headset
- heroic
- heroic-unwrapped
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
- morgen
- mqtt-explorer
- netron
- nix-tour
- obsidian
- openfortivpn-webview
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- penpot-desktop
- pocket-casts
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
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
- session-desktop
- sharedown
- shogihome
- sieve-editor-gui
- signal-desktop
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
- unofficial-homestuck-collection
- vacuum-tube
- vesktop
- voicevox
- vrcx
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

---

Error logs: `x86_64-linux`

winboat
<pre>npm error [--install-strategy &lt;hoisted|nested|shallow|linked&gt;] [--legacy-bundling]
npm error [--global-style] [--omit &lt;dev|optional|peer&gt; [--omit &lt;dev|optional|peer&gt; ...]]
npm error [--include &lt;prod|dev|optional|peer&gt; [--include &lt;prod|dev|optional|peer&gt; ...]]
npm error [--strict-peer-deps] [--foreground-scripts] [--ignore-scripts] [--no-audit]
npm error [--no-bin-links] [--no-fund] [--dry-run]
npm error [-w|--workspace &lt;workspace-name&gt; [-w|--workspace &lt;workspace-name&gt; ...]]
npm error [--workspaces] [--include-workspace-root] [--install-links]
npm error
npm error aliases: clean-install, ic, install-clean, isntall-clean
npm error
npm error Run &quot;npm help ci&quot; for more info
npm error A complete log of this run can be found in: /build/cache/_logs/2025-11-21T15_54_51_569Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
