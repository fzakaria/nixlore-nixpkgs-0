From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.10.7 -> 3.10.9
Date: Thu, 05 Feb 2026 18:52:59 +0000
Message-ID: <484614.c3855554830@nixpkgs.nixlore.dev>
In-Reply-To: <484614@nixpkgs.nixlore.dev>
References: <484614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484614#issuecomment-3855554830
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484614`
Commit: `7924b05a7c98ad3b4f73a22da18c9ebfa4d18682`

---
### `aarch64-linux`

  :x: 17 packages failed to build:

- discourse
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

  :white_check_mark: 166 packages built:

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
- flutter (flutter338, flutterPackages-bin.stable, flutterPackages-bin.v3_38, flutterPackages.stable, flutterPackages.v3_38)
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- flutter335 (flutterPackages-bin.v3_35, flutterPackages.v3_35)
- flutter341 (flutterPackages-bin.beta, flutterPackages-bin.v3_41, flutterPackages.beta, flutterPackages.v3_41)
- flutterPackages-source.beta (flutterPackages-source.v3_41)
- flutterPackages-source.v3_38 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- flutterPackages-source.v3_35
- fvm
- fvm.pubcache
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
- pied
- pied.debug
- pied.pubcache
- piliplus
- piliplus.debug
- piliplus.pubcache
- plant-it-frontend
- plant-it-frontend.pubcache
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
Error: Command failed: /nix/store/swjm4wz8nc68rfg2m2dbrvdvvz7c054c-electron-38.8.0/bin/electron /build/source/build/getElectronVersion.mjs
    at genericNodeError (node:internal/errors:985:15)
    at wrappedFn (node:internal/errors:539:14)
    at checkExecSyncError (node:child_process:925:11)
    at execFileSync (node:child_process:961:15)
    at getElectronTargetVersion (file:///build/source/node_modules/.vite-temp/vite.config.ts.timestamp-1770313657986-27b1a8efeb2528.mjs:186:18)
    at file:///build/source/node_modules/.vite-temp/vite.config.ts.timestamp-1770313657986-27b1a8efeb2528.mjs:218:46
    at loadConfigFromFile (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:49224:64)
    at async resolveConfig (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:48718:24)
    at async createBuilder (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:46707:18)
    at async CAC.&lt;anonymous&gt; (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/cli.js:862:23)
 ELIFECYCLE  Command failed with exit code 1.</pre>
