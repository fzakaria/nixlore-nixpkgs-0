From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron{,-bin,-chromedriver}: 43 -> 45
Date: Thu, 05 Nov 2026 18:18:42 +0000
Message-ID: <582633.c6665717481@nixpkgs.nixlore.dev>
In-Reply-To: <582633@nixpkgs.nixlore.dev>
References: <582633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582633#issuecomment-6665717481
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582633`
Commit: `e60fcc63912200d52ed05469e750ba9d43227bfa`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- inav-configurator

  ❌ 8 packages failed to build:

- ddm
- dopamine
- isabelle
- isabelle-components.isabelle-linter
- musicfree-desktop
- pvzge
- silverfort-client
- tlaps

  ✅ 89 packages built:

- affine
- bilibili
- affine-bin
- bitwarden-directory-connector
- blockbench
- bruno
- aonsoku
- camunda-modeler
- caprine
- antimatter-dimensions
- cheating-daddy
- deezer-desktop
- chatd
- expresslrs-configurator
- awakened-poe-trade
- fastmail-desktop
- fcast-receiver
- figma-linux
- filen-desktop
- flaci
- ariang-native
- folia-major
- electron-fiddle
- folo
- goofcord
- google-chat-linux
- github-desktop
- gridtracker2
- headlamp
- headset
- gdlauncher-carbon
- bitfocus-companion
- kando
- joplin-desktop
- kopia-ui
- antares
- kuro
- morgen
- mqtt-explorer
- marktext
- mullvad-vpn
- nix-tour
- openfortivpn-webview
- anytype
- pritunl-client
- protonmail-desktop
- obsidian
- proton-pass
- raindrop
- revolt-desktop
- recordly
- ride
- r2modman
- shogihome
- sieve-editor-gui
- slacky
- session-desktop
- sparkle
- standardnotes
- stretchly
- sylk
- terra-station
- tetrio-desktop
- thorium-reader
- siyuan
- threema-desktop
- twinejs
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- frama-c-gui
- repath-studio
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- waypaper-engine
- wire-desktop
- graphest
- ytmdesktop
- yandex-music
- z-library-desktop
- zepp-simulator
- slimevr
- voicevox
- vikunja-desktop
- itch
- bs-manager

---

Error logs: `x86_64-linux`

dopamine
<pre>npm error make: *** [better_sqlite3.target.mk:140: Release/obj.target/better_sqlite3/src/better_sqlite3.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/kwnng131d6nb0k6vlrm2rr6q77m81ikp-nodejs-slim-24.21.0-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Linux 6.12.115
npm error gyp ERR! command &quot;/nix/store/fisi9algzl2pcxb2xfhgp2yw5mzjfdwg-nodejs-slim-24.21.0/bin/node&quot; &quot;/nix/store/kwnng131d6nb0k6vlrm2rr6q77m81ikp-nodejs-slim-24.21.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot; &quot;--release&quot;
npm error gyp ERR! cwd /build/source/node_modules/better-sqlite3
npm error gyp ERR! node -v v24.21.0
npm error gyp ERR! node-gyp -v v12.4.0
npm error gyp ERR! $npm_package_name better-sqlite3
npm error gyp ERR! $npm_package_version 12.11.1
npm error gyp ERR! not ok
npm verbose cwd /build/source
npm verbose os Linux 6.12.115
npm verbose node v24.21.0
npm verbose npm  v11.19.0
npm verbose exit 1
npm verbose code 1
npm error Log files were not written due to an error writing to the directory: /nix/store/gkfpspr1yn8530ad93vggaaf4wb8d0ws-dopamine-3.0.9-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

isabelle
<pre>*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 129 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 111 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 107 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 74 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 26 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 94 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 65 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 81 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
Unfinished session(s): HOL-SMT_Examples

Finished at Thu Nov 5 17:07:55 GMT 2026
0:00:52 elapsed time, 0:02:32 cpu time, factor 2.93</pre>

musicfree-desktop
<pre>[DATA]
[FAILED] node-gyp failed to rebuild &#x27;/build/source/node_modules/better-sqlite3&#x27;
[FAILED] node-gyp failed to rebuild &#x27;/build/source/node_modules/better-sqlite3&#x27;
[FAILED] node-gyp failed to rebuild &#x27;/build/source/node_modules/better-sqlite3&#x27;

An unhandled rejection has occurred inside Forge:
Error: node-gyp failed to rebuild &#x27;/build/source/node_modules/better-sqlite3&#x27;
at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:118:24)
    at ChildProcess.emit (node:events:514:28)
    at ChildProcess._handle.onexit (node:internal/child_process:295:12)
  electron-forge:plugin:webpack handling process exit with: { cleanup: true } +3m

ERROR: `npm run package [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (package) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>
