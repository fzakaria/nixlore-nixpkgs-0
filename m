From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [25.11] electron_42: init at 42.1.0, electron_{39,40,41}: updates
Date: Tue, 19 May 2026 20:50:24 +0000
Message-ID: <521597.c4491929773@nixpkgs.nixlore.dev>
In-Reply-To: <521597@nixpkgs.nixlore.dev>
References: <521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521597#issuecomment-4491929773
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521597`
Commit: `2c22d8026dd70eafaf7975e9c075d0f724d0732b`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- cherry-studio
- electron_37
- electron_37-bin
- electron_38
- electron_38-bin
- rstudio
- rstudioWrapper
- whalebird

  :x: 3 packages failed to build:

- ddm
- session-desktop
- winboat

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
- chatd
- deezer-desktop
- deltachat-desktop
- drawio
- drawio-headless
- e-search
- electron (electron_41)
- electron-bin (electron_41-bin)
- electron-chromedriver (electron-chromedriver_41)
- electron-chromedriver_37
- electron-chromedriver_38
- electron-chromedriver_39
- electron-chromedriver_40
- electron-chromedriver_42
- electron-fiddle
- electron_39
- electron_39-bin
- electron_40
- electron_40-bin
- electron_42
- electron_42-bin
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
- sharedown
- shogihome
- sieve-editor-gui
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

session-desktop
<pre>npm error ../src/better_sqlite3.cpp:2433:5: note: here
npm error  2433 |     case SQLITE_FLOAT:
npm error       |     ^~~~
npm error make: *** [better_sqlite3.target.mk:140: Release/obj.target/better_sqlite3/src/better_sqlite3.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/@electron/node-gyp/lib/build.js:215:23)
npm error gyp ERR! System Linux 6.12.69-hardened1
npm error gyp ERR! command &quot;/nix/store/qbj1w0y8ilv183jhdv2ws6dfhzph680p-nodejs-22.22.2/bin/node&quot; &quot;/build/source/node_modules/.bin/node-gyp&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /build/source/node_modules/@signalapp/better-sqlite3
npm error gyp ERR! node -v v22.22.2
npm error gyp ERR! node-gyp -v v10.2.0-electron.1
npm error gyp ERR! not ok
npm verbose cwd /build/source
npm verbose os Linux 6.12.69-hardened1
npm verbose node v22.22.2
npm verbose npm  v10.9.7
npm verbose exit 1
npm verbose code 1
npm error A complete log of this run can be found in: /build/tmp.ZXFFO48sIt/.npm/_logs/2026-05-19T20_45_25_187Z-debug-0.log</pre>

winboat
<pre>../../build/renderer/assets/index-BClKkE2X.js   2,454.84 kB │ gzip: 657.82 kB
✓ built in 8.58s
Renderer &amp; main successfully transpiled! (ready to be built with electron-builder)
npm warn Unknown cli config &quot;--linux&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  • electron-builder  version=26.0.12 os=6.12.69-hardened1
  • loaded configuration  file=/build/source/electron-builder.json
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=41.6.1 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=argon2 arch=x64
  ⨯ Could not detect abi for version 41.6.1 and runtime electron.  Updating &quot;node-abi&quot; might help solve this issue if it is a new release of electron  failedTask=build stackTrace=Error: Could not detect abi for version 41.6.1 and runtime electron.  Updating &quot;node-abi&quot; might help solve this issue if it is a new release of electron
    at Object.getAbi (/build/source/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at PrebuildInstall.prebuiltModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:61:179)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:70:37)
    at Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:143:35)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:115:17)</pre>
