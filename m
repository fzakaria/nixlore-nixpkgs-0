From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.11] electron_{39,40,41}: updates
Date: Fri, 24 Apr 2026 15:11:14 +0000
Message-ID: <513007.c4314208908@nixpkgs.nixlore.dev>
In-Reply-To: <513007@nixpkgs.nixlore.dev>
References: <513007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513007#issuecomment-4314208908
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513007`
Commit: `b6e516cfb4fe82a43bf14593283fbe227f4cbdd0`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ddm
- session-desktop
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
- fastmail-desktop
- fcast-receiver
- feishin
- figma-linux
- flaci
- folo
- freetube
- gclient2nix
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
npm error gyp ERR! command &quot;/nix/store/6s9qrnf23whlvphz6p5fkczfhpaj0zya-nodejs-22.22.2/bin/node&quot; &quot;/build/source/node_modules/.bin/node-gyp&quot; &quot;rebuild&quot;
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
npm error A complete log of this run can be found in: /build/tmp.l2QwmdzF0f/.npm/_logs/2026-04-24T14_55_59_641Z-debug-0.log</pre>

winboat
<pre>../../build/renderer/assets/index-BClKkE2X.js   2,454.84 kB │ gzip: 657.82 kB
✓ built in 19.89s
Renderer &amp; main successfully transpiled! (ready to be built with electron-builder)
npm warn Unknown cli config &quot;--linux&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  • electron-builder  version=26.0.12 os=6.12.69-hardened1
  • loaded configuration  file=/build/source/electron-builder.json
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=41.3.0 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=argon2 arch=x64
  ⨯ Could not detect abi for version 41.3.0 and runtime electron.  Updating &quot;node-abi&quot; might help solve this issue if it is a new release of electron  failedTask=build stackTrace=Error: Could not detect abi for version 41.3.0 and runtime electron.  Updating &quot;node-abi&quot; might help solve this issue if it is a new release of electron
    at Object.getAbi (/build/source/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at PrebuildInstall.prebuiltModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:61:179)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:70:37)
    at Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:143:35)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:115:17)</pre>
