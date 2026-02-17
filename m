From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Tue, 17 Feb 2026 03:58:22 +0000
Message-ID: <482877.c3912100020@nixpkgs.nixlore.dev>
In-Reply-To: <482877@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#issuecomment-3912100020
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482877`
Commit: `33c711cb95457ac1bba2acacc7a340bfe3599103`

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- plant-it-frontend

  :x: 16 packages failed to build:

- discourseAllPlugins
- fladder
- fladder.pubcache
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- python314Packages.flet-cli
- python314Packages.flet-cli.dist
- python314Packages.flet-desktop
- python314Packages.flet-desktop.dist
- python314Packages.flet-web
- python314Packages.flet-web.dist
- voicevox

  :white_check_mark: 174 packages built:

- adw-gtk3
- ags
- alisthelper
- alisthelper.debug
- alisthelper.pubcache
- badgemagic-app
- badgemagic-app.debug
- badgemagic-app.pubcache
- bitwarden-desktop
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- chatmcp
- chatmcp.debug
- chatmcp.pubcache
- cosmic-settings-daemon
- dart
- dart-sass
- dart-sass.pubcache
- dart-source
- discourse
- domine
- domine.pubcache
- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- feishin
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- flclash
- flclash.debug
- flclash.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- fluffychat
- fluffychat-web
- fluffychat-web.pubcache
- fluffychat.debug
- fluffychat.pubcache
- flutter (flutter341, flutterPackages-bin.stable, flutterPackages-bin.v3_41, flutterPackages.stable, flutterPackages.v3_41)
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- flutter335 (flutterPackages-bin.v3_35, flutterPackages.v3_35)
- flutter338 (flutterPackages-bin.v3_38, flutterPackages.v3_38)
- flutterPackages-source.v3_41 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- flutterPackages-source.v3_35
- flutterPackages-source.v3_38
- fvm
- fvm.pubcache
- gitbutler
- gitlab
- gitlab-ee
- gopeed
- gopeed.debug
- gopeed.pubcache
- homer
- hover
- hyprpanel
- interstellar
- interstellar.debug
- interstellar.pubcache
- intiface-central
- intiface-central.debug
- intiface-central.pubcache
- jekyll
- jellyflix
- jellyflix.debug
- jellyflix.pubcache
- jsonnet
- jsonnet.doc
- kazumi
- kazumi.debug
- kazumi.pubcache
- libretrack
- libretrack.debug
- libretrack.pubcache
- localsend
- localsend.debug
- localsend.pubcache
- mangayomi
- mangayomi.debug
- mangayomi.pubcache
- mealie
- mealie.dist
- melos
- melos.pubcache
- mhabit
- mhabit.debug
- mhabit.pubcache
- musicpod
- musicpod.debug
- musicpod.pubcache
- oneanime
- oneanime.debug
- oneanime.pubcache
- onyx
- onyx.debug
- onyx.pubcache
- peertube
- peertube.cli
- peertube.runner
- pied
- pied.debug
- pied.pubcache
- piliplus
- piliplus.debug
- piliplus.pubcache
- plezy
- plezy.debug
- plezy.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- proxypin
- proxypin.debug
- proxypin.pubcache
- quarto
- quartoMinimal
- r2modman
- recon
- recon.debug
- recon.pubcache
- redisinsight
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- saber
- saber.debug
- saber.pubcache
- server-box
- server-box.debug
- server-box.pubcache
- serverpod_cli
- serverpod_cli.pubcache
- shopware-cli
- sideswap
- sideswap.debug
- sideswap.pubcache
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- sly
- sly.debug
- sly.pubcache
- tts-mod-vault
- tts-mod-vault.debug
- tts-mod-vault.pubcache
- tuliprox
- unsure
- unsure.pubcache
- vaultwarden-webvault
- venera
- venera.debug
- venera.pubcache
- vikunja
- vikunja-desktop
- vscode-runner
- vscode-runner.pubcache
- windsend
- windsend.debug
- windsend.pubcache
- wox
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `aarch64-linux`

voicevox
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
 WARN  Unsupported engine: wanted: {&quot;node&quot;:&quot;&gt;=22.14.0 &lt;23&quot;} (current: {&quot;node&quot;:&quot;v24.13.0&quot;,&quot;pnpm&quot;:&quot;10.28.0&quot;})

&gt; voicevox@0.25.1 electron:build:compile /build/source
&gt; cross-env VITE_TARGET=electron vite build

failed to load config from /build/source/vite.config.ts
error during build:
Error: Command failed: /nix/store/j80rf2ny4nkn0iz73gjv4dmarsf49dki-electron-38.8.1/bin/electron /build/source/build/getElectronVersion.mjs
    at genericNodeError (node:internal/errors:985:15)
    at wrappedFn (node:internal/errors:539:14)
    at checkExecSyncError (node:child_process:925:11)
    at execFileSync (node:child_process:961:15)
    at getElectronTargetVersion (file:///build/source/node_modules/.vite-temp/vite.config.ts.timestamp-1771295488109-6cda5df57f648.mjs:186:18)
    at file:///build/source/node_modules/.vite-temp/vite.config.ts.timestamp-1771295488109-6cda5df57f648.mjs:218:46
    at loadConfigFromFile (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:49224:64)
    at async resolveConfig (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:48718:24)
    at async createBuilder (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:46707:18)
    at async CAC.&lt;anonymous&gt; (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/cli.js:862:23)
 ELIFECYCLE  Command failed with exit code 1.</pre>
