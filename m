From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] electron_{43,44,45}: updates
Date: Thu, 12 Nov 2026 18:24:07 +0000
Message-ID: <587148.c6832239458@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148#issuecomment-6832239458
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587148`
Commit: `3bdc78927dfa4fb0d41cf1a41ebe6de4263cf9c9`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pvzge

  ❌ 5 packages failed to build:

- ddm
- silverfort-client
- splayer-next
- rstudio
- rstudioWrapper

  ✅ 159 packages built:

- electron-chromedriver (electron-chromedriver_45)
- electron-chromedriver_43
- electron-chromedriver_44
- electron-bin (electron_45-bin)
- electron (electron_45)
- awakened-poe-trade
- chatd
- affine-bin
- ariang-native
- bitfocus-companion
- bilibili
- electron_43-bin
- bitwarden-directory-connector
- falkor
- fcast-receiver
- electron_44-bin
- caprine
- bruno
- deezer-desktop
- electron-fiddle
- flaci
- camunda-modeler
- antimatter-dimensions
- affine
- fastmail-desktop
- aonsoku
- antares
- cheating-daddy
- google-chat-linux
- blockbench
- expresslrs-configurator
- folo
- gridtracker2
- headset
- geogebra6
- headlamp
- electron_44
- drawio
- filen-desktop
- folia-major
- gitify
- figma-linux
- joplin-desktop
- kando
- drawio-headless
- breaktimer
- freetube
- legcord
- appium-inspector
- gomuks-desktop
- github-desktop
- kuro
- goofcord
- graphest
- electron_43
- equibop
- mattermost-desktop
- httptoolkit
- losslesscut
- deltachat-desktop
- notion-electron
- netron
- nix-tour
- morgen
- knockoutcitylauncher
- kopia-ui
- ente-desktop
- lx-music-desktop
- mqtt-explorer
- mailspring
- openfortivpn-webview
- marktext
- pocket-casts
- iptvnator
- proton-pass
- pandoc-drawio-filter
- breitbandmessung
- bitwarden-desktop
- actual-client
- obsidian
- protonmail-desktop
- paseo-desktop
- picgo
- recordly
- dopamine
- pear-desktop
- pritunl-client
- revolt-desktop
- opencode-desktop
- sieve-editor-gui
- r2modman
- raindrop
- mullvad-vpn
- session-desktop
- stoat-desktop
- standardnotes
- isabelle
- musicfree-desktop
- rocketchat-desktop
- python314Packages.mkdocs-drawio-exporter
- slacky
- terra-station
- isabelle-components.isabelle-linter
- shogihome
- sparkle
- tetrio-desktop
- stretchly
- trilium-desktop
- element-desktop
- uivonim
- threema-desktop
- twinejs
- uhk-agent
- uhk-udev-rules
- ride
- thorium-reader
- vacuum-tube
- sylk
- ivpn-ui
- teams-for-linux
- super-productivity
- tlaps
- whatsapp-electron
- webeep-sync
- yandex-music
- waypaper-engine
- vikunja-desktop
- webtorrent_desktop
- ytmdesktop
- zennotes-desktop
- vesktop
- z-library-desktop
- zulip
- unofficial-homestuck-collection
- zepp-simulator
- podman-desktop
- wire-desktop
- winboat
- webcord
- siyuan
- gdlauncher-carbon
- webcord-vencord
- goose-desktop
- t3code
- repath-studio
- feishin
- vrcx
- frama-c-gui
- sharedown
- voicevox
- ytdownloader
- python313Packages.mkdocs-drawio-exporter
- anytype
- signal-desktop
- slimevr
- itch
- heroic-unwrapped
- heroic
- bs-manager

---

splayer-next
<pre>  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (5534) panicked at /build/splayer-next-1.1.0-vendor/source-registry-0/aws-lc-sys-0.43.0/builder/main.rs:695:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
Internal Error: Build failed with exit code 101
    at ChildProcess.&lt;anonymous&gt; (file:///build/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+runtime@1.10.0_@types+node@22.19.17_node-addon-api@8.9.1/node_modules/@napi-rs/cli/dist/cli.js:6550:36)
    at ChildProcess.wrapper (node:events:639:12)
    at ChildProcess.emit (node:events:526:24)
    at ChildProcess._handle.onexit (node:internal/child_process:324:12)
[BuildNative] 模块构建失败，进程异常退出 1
[ELIFECYCLE] Command failed with exit code 1.
[ELIFECYCLE] Command failed with exit code 1.</pre>

rstudio
<pre>node_modules/@vscode/vsce/vsce: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/@vscode/test-electron/killTree.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/sh&quot;
node_modules/@vscode/test-electron/.husky/pre-commit: interpreter directive changed from &quot;#!/usr/bin/env sh&quot; to &quot;/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/sh&quot;
node_modules/rimraf/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/pinyin/bin/pinyin: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/nanoid/bin/nanoid.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/http-server/bin/http-server: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/concurrently/dist/bin/concurrently.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/crc-32/bin/crc32.njs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/sentence-splitter/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/tree-kill/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/terser/bin/uglifyjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/terser/bin/terser: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/touch/bin/nodetouch.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/acorn-jsx/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/esbuild-windows-arm64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/en_AU.aff&#x27;: File exists</pre>
