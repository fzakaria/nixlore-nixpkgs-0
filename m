From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron{,-bin,-chromedriver}: 38 -> 41
Date: Fri, 20 Mar 2026 16:08:21 +0000
Message-ID: <501642.c4099295684@nixpkgs.nixlore.dev>
In-Reply-To: <501642@nixpkgs.nixlore.dev>
References: <501642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501642#issuecomment-4099295684
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501642`
Commit: `8dd5707f79f54149d48e74c3224bedf2e72639a0`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- ddm
- logseq
- marktext
- sieve-editor-gui
- silverfort-client
- splayer
- winboat

  :white_check_mark: 99 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- awakened-poe-trade
- bilibili
- bitwarden-directory-connector
- blockbench
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- cheating-daddy
- deezer-desktop
- drawio
- drawio-headless
- e-search
- electron-fiddle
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
- gitify
- goofcord
- google-chat-linux
- graphest
- gridtracker2
- headset
- inav-configurator
- isabelle
- isabelle-components.isabelle-linter
- itch
- ivpn-ui
- jitsi-meet-electron
- joplin-desktop
- kando
- kopia-ui
- kuro
- legcord
- morgen
- mqtt-explorer
- nix-tour
- obsidian
- openfortivpn-webview
- openscreen
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- pear-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- python314Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter.dist
- r2modman
- redisinsight
- repath-studio
- revolt-desktop
- ride
- session-desktop
- sharedown
- siyuan
- slacky
- solidtime-desktop
- sparkle
- standardnotes
- stretchly
- sylk
- sylk.deps
- sylk.electronDeps
- terra-station
- tetrio-desktop
- thorium-reader
- threema-desktop
- tlaps
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- vikunja-desktop
- voicevox
- webtorrent_desktop
- whatsapp-electron
- yandex-music
- ytdownloader
- ytmdesktop
- z-library-desktop
- zap-chip-gui
- zepp-simulator

---

Error logs: `x86_64-linux`

logseq
<pre>npm error    77 |                 SQLITE_VALUE_TO_JS(value, isolate, safe_ints, value);
npm error       |                 ^~~~~~~~~~~~~~~~~~
npm error make: *** [better_sqlite3.target.mk:138: Release/obj.target/better_sqlite3/src/better_sqlite3.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/build/source/static/node_modules/@electron/node-gyp/lib/build.js:215:23)
npm error gyp ERR! System Linux 6.18.9-zen1
npm error gyp ERR! command &quot;/nix/store/4pl6afcwfmv0xn65r7mqjy3avpb785j9-nodejs-slim-24.14.0/bin/node&quot; &quot;/build/source/static/node_modules/.bin/node-gyp&quot; &quot;rebuild&quot; &quot;--release&quot;
npm error gyp ERR! cwd /build/source/static/node_modules/better-sqlite3
npm error gyp ERR! node -v v24.14.0
npm error gyp ERR! node-gyp -v v10.2.0-electron.1
npm error gyp ERR! not ok
|npm verbose cwd /build/source/static
|npm verbose os Linux 6.18.9-zen1
|npm verbose node v24.14.0
|npm verbose npm  v11.9.0
|npm verbose exit 1
|npm verbose code 1
|npm error A complete log of this run can be found in: /build/tmp.FPk0aGZtXr/.npm/_logs/2026-03-20T16_07_06_758Z-debug-0.log
|</pre>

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
error /build/source/node_modules/ced: Command failed.
Exit code: 127
Command: node-gyp rebuild
Arguments:
Directory: /build/source/node_modules/ced
Output:
/bin/sh: node-gyp: not found
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.</pre>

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

splayer
<pre>      |                 ^~~~~~~~~~~~~~~~~~
../src/util/data.cpp:42:9: note: here
   42 |         case SQLITE_FLOAT:                                                         \
      |         ^~~~
../src/util/data.cpp:77:17: note: in expansion of macro &#x27;SQLITE_VALUE_TO_JS&#x27;
   77 |                 SQLITE_VALUE_TO_JS(value, isolate, safe_ints, value);
      |                 ^~~~~~~~~~~~~~~~~~
make: *** [better_sqlite3.target.mk:138: Release/obj.target/better_sqlite3/src/better_sqlite3.o] Error 1
rm ba23eeee118cd63e16015df367567cb043fed872.intermediate
make: Leaving directory &#x27;/build/source/node_modules/.pnpm/better-sqlite3@12.6.2/node_modules/better-sqlite3/build&#x27;
gyp ERR! build error
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/lib/build.js:219:23)
gyp ERR! System Linux 6.18.9-zen1
gyp ERR! command &quot;/nix/store/4pl6afcwfmv0xn65r7mqjy3avpb785j9-nodejs-slim-24.14.0/bin/node&quot; &quot;/build/source/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot; &quot;--release&quot;
gyp ERR! cwd /build/source/node_modules/.pnpm/better-sqlite3@12.6.2/node_modules/better-sqlite3
gyp ERR! node -v v24.14.0
gyp ERR! node-gyp -v v11.5.0
gyp ERR! not ok
\</pre>
