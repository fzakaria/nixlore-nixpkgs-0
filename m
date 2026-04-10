From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] electron-{source,bin,chromedriver}: updates
Date: Fri, 10 Apr 2026 11:18:29 +0000
Message-ID: <501579.c4223338755@nixpkgs.nixlore.dev>
In-Reply-To: <501579@nixpkgs.nixlore.dev>
References: <501579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501579#issuecomment-4223338755
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501579`
Commit: `889f33c909e14ffbe9e70c764ec23efbc4181239`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- ddm
- marktext
- musicfree-desktop
- sieve-editor-gui
- silverfort-client

  :white_check_mark: 144 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- aonsoku
- appium-inspector
- awakened-poe-trade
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
- cheating-daddy
- cherry-studio
- deezer-desktop
- deltachat-desktop
- drawio
- drawio-headless
- e-search
- electron (electron_41)
- electron-bin (electron_41-bin)
- electron-chromedriver (electron-chromedriver_41)
- electron-chromedriver_39
- electron-chromedriver_40
- electron-fiddle
- electron_39
- electron_39-bin
- electron_40
- electron_40-bin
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
- graphest
- gridtracker2
- headset
- heroic
- heroic-unwrapped
- httptoolkit
- inav-configurator
- isabelle
- isabelle-components.isabelle-linter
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
- mattermost-desktop
- morgen
- mqtt-explorer
- netron
- nix-tour
- obsidian
- openfortivpn-webview
- openscreen
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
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
- python313Packages.mkdocs-drawio-exporter.dist
- python314Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter.dist
- r2modman
- redisinsight
- repath-studio
- revolt-desktop
- ride
- rocketchat-desktop
- session-desktop
- sharedown
- shogihome
- signal-desktop
- siyuan
- slacky
- solidtime-desktop
- sparkle
- splayer
- standardnotes
- stretchly
- super-productivity
- sylk
- sylk.deps
- sylk.electronDeps
- teams-for-linux
- terra-station
- tetrio-desktop
- thorium-reader
- threema-desktop
- tlaps
- trilium-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- vesktop
- vikunja-desktop
- voicevox
- vrcx
- webcord
- webcord-vencord
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- winboat
- yandex-music
- ytdownloader
- ytmdesktop
- z-library-desktop
- zap-chip-gui
- zepp-simulator
- zulip

---

Error logs: `x86_64-linux`

marktext
<pre>warning mapped-disposable@1.0.3: The engine &quot;atom&quot; appears to be invalid.
[3/4] Linking dependencies...
warning &quot; &gt; eslint-config-standard@16.0.3&quot; has incorrect peer dependency &quot;eslint@^7.12.1&quot;.
warning &quot; &gt; eslint-config-standard@16.0.3&quot; has incorrect peer dependency &quot;eslint-plugin-promise@^4.2.1 || ^5.0.0&quot;.
[4/4] Building fresh packages...
info This package requires node-gyp, which is not currently installed. Yarn will attempt to automatically install it. If this fails, you can run &quot;yarn global add node-gyp&quot; to manually install it.
[1/4] Resolving packages...
[2/4] Fetching packages...
[3/4] Linking dependencies...
[4/4] Building fresh packages...
success Installed &quot;node-gyp@8.4.1&quot; with binaries:
      - node-gyp
error /build/source/node_modules/fontmanager-redux: Command failed.
Exit code: 127
Command: node-gyp rebuild
Arguments:
Directory: /build/source/node_modules/fontmanager-redux
Output:
/bin/sh: node-gyp: not found
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.</pre>

musicfree-desktop
<pre>[DATA]
[FAILED] node-gyp failed to rebuild &#x27;/build/source/node_modules/better-sqlite3&#x27;
[FAILED] node-gyp failed to rebuild &#x27;/build/source/node_modules/better-sqlite3&#x27;
[FAILED] node-gyp failed to rebuild &#x27;/build/source/node_modules/better-sqlite3&#x27;

An unhandled rejection has occurred inside Forge:
Error: node-gyp failed to rebuild &#x27;/build/source/node_modules/better-sqlite3&#x27;
at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:118:24)
    at ChildProcess.emit (node:events:508:28)
    at ChildProcess._handle.onexit (node:internal/child_process:294:12)
  electron-forge:plugin:webpack handling process exit with: { cleanup: true } +2m

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (package) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>

sieve-editor-gui
<pre>npm error [--strict-peer-deps] [--foreground-scripts] [--ignore-scripts]
npm error [--allow-git &lt;all|none|root&gt;] [--no-audit] [--no-bin-links] [--no-fund]
npm error [--dry-run]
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
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
