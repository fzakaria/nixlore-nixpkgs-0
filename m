From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Sun, 13 Sep 2026 23:47:10 +0000
Message-ID: <562933.c5657136891@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#issuecomment-5657136891
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562933`
Commit: `3669eca1ee5cabedb3800c558d1676e92a638ae8`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- redisinsight
- rstudio
- rstudioWrapper

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- tuliprox

  ✅ 102 packages built:

- ags
- bitwarden-desktop
- bluebubbles
- butterfly
- caelestia-cli
- caelestia-shell
- chameleonultragui
- commet-chat
- convertall
- cosmic-settings-daemon
- adw-gtk3
- dart (dart-source)
- dart-bin
- dart-sass
- dartHooks.dartFixupHook
- dart_frog_cli
- badgemagic-app
- domine
- cwtch-ui
- alisthelper
- firmware-updater
- bitfocus-companion
- bazarr
- ente-auth
- flet-client-flutter
- finamp
- fluffychat
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutter (flutter347, flutterPackages-bin.stable, flutterPackages-bin.v3_47, flutterPackages.stable, flutterPackages.v3_47)
- fladder
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- flutter335 (flutterPackages-bin.v3_35, flutterPackages.v3_35)
- flutter338 (flutterPackages-bin.v3_38, flutterPackages.v3_38)
- flutter341 (flutterPackages-bin.v3_41, flutterPackages.v3_41)
- fluffychat-web
- flutter344 (flutterPackages.v3_44, flutterPackages-bin.v3_44)
- fvm
- gitbutler
- homer
- hover
- jaspr_cli
- gitlab
- gitlab-ee
- jsonnet
- jekyll
- intiface-central
- gopeed
- interstellar
- jellyflix
- mangayomi
- melos
- libretrack
- kelivo
- misskey
- mealie
- n8n
- mono_repo
- kazumi
- localsend
- mhabit
- nixpkgs-manual
- peertube
- pana
- pied
- nordvpn
- protoc-gen-dart
- musicpod
- oneanime
- onyx
- plezy
- piliplus
- quartoMinimal
- proxypin
- r2modman
- quarkdown
- quickgui
- python314Packages.otter-grader
- recon
- quarto
- rstudioServerWrapper
- rustdesk-flutter
- saber
- shopware-cli
- serverpod_cli
- sly
- server-box
- sideswap
- unsure
- vaultwarden-webvault
- vikunja
- vikunja-desktop
- python313Packages.otter-grader
- tts-mod-vault
- vscode-runner
- webdev
- voicevox
- rstudio-server
- simple-live-app
- windsend
- wox
- yubioath-flutter
- zammad

---

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 1m 36s
[parse exception: duplicate export name (at 0:23365)]
Fatal: error parsing wasm (try --debug for more info)
2026-09-13T23:46:01.733341Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/irqa3dbpy5a8gv7dddn9l5ylj3wdzj4z-binaryen-132/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-a2e993a0fc94905_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-09-13T23:46:01.733472Z ERROR error from build pipeline</pre>

[`tuliprox` is broken on Hydra as well](https://hydra.nixos.org/job/nixpkgs/unstable/tuliprox.x86_64-linux)
