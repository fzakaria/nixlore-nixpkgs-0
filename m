From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron-source: updates, use yarn-berry; electron-{bin,chromedriver}: updates
Date: Wed, 21 Jan 2026 17:42:46 +0000
Message-ID: <482072.c3780029929@nixpkgs.nixlore.dev>
In-Reply-To: <482072@nixpkgs.nixlore.dev>
References: <482072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482072#issuecomment-3780029929
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482072`
Commit: `044e4cf12968272bc031c7ee83cb0576d891d3e3`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- chatd
- ddm
- pocket-casts
- sieve-editor-gui
- silverfort-client

  :white_check_mark: 126 packages built:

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
- cheating-daddy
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
- expresslrs-configurator
- fastmail-desktop
- fcast-receiver
- feishin
- figma-linux
- filen-desktop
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
- lx-music-desktop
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
- pear-desktop
- penpot-desktop
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- python314Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter.dist
- r2modman
- redisinsight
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
- splayer
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- tetrio-desktop
- thorium-reader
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
- winboat
- yandex-music
- ytdownloader
- ytmdesktop
- zap-chip-gui
- zepp-simulator
- zulip

---

Error logs: `x86_64-linux`

pocket-casts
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
npm error A complete log of this run can be found in: /build/cache/_logs/2026-01-21T16_59_37_696Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

sieve-editor-gui
<pre>npm error [--global-style] [--omit &lt;dev|optional|peer&gt; [--omit &lt;dev|optional|peer&gt; ...]]
npm error [--include &lt;prod|dev|optional|peer&gt; [--include &lt;prod|dev|optional|peer&gt; ...]]
npm error [--strict-peer-deps] [--foreground-scripts] [--ignore-scripts] [--no-audit]
npm error [--no-bin-links] [--no-fund] [--dry-run]
npm error [-w|--workspace &lt;workspace-name&gt; [-w|--workspace &lt;workspace-name&gt; ...]]
npm error [--workspaces] [--include-workspace-root] [--install-links]
npm error
npm error aliases: clean-install, ic, install-clean, isntall-clean
npm error
npm error Run &quot;npm help ci&quot; for more info
npm error Log files were not written due to an error writing to the directory: /nix/store/5i2nkf2xjpzf6cwll8ik5h78spc8cry4-sieve-editor-gui-0.6.1-unstable-2025-03-12-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
