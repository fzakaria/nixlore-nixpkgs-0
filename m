From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Sun, 13 Sep 2026 16:47:24 +0000
Message-ID: <562933.c5654635926@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#issuecomment-5654635926
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562933`
Commit: `e37351b8ced68fdc80636eda19d4b1985c8b25c6`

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
- domine
- badgemagic-app
- alisthelper
- cwtch-ui
- fladder
- bitfocus-companion
- bazarr
- firmware-updater
- ente-auth
- flutter (flutter347, flutterPackages-bin.stable, flutterPackages-bin.v3_47, flutterPackages.v3_47, flutterPackages.stable)
- flet-client-flutter
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- fluffychat
- finamp
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- flutter335 (flutterPackages-bin.v3_35, flutterPackages.v3_35)
- flutter338 (flutterPackages-bin.v3_38, flutterPackages.v3_38)
- flutter341 (flutterPackages-bin.v3_41, flutterPackages.v3_41)
- fluffychat-web
- flutter344 (flutterPackages-bin.v3_44, flutterPackages.v3_44)
- gitbutler
- fvm
- hover
- gitlab
- jaspr_cli
- jekyll
- gitlab-ee
- gopeed
- jsonnet
- homer
- interstellar
- intiface-central
- localsend
- jellyflix
- melos
- libretrack
- misskey
- kelivo
- mono_repo
- kazumi
- n8n
- mangayomi
- mealie
- mhabit
- pana
- peertube
- oneanime
- nixpkgs-manual
- pied
- protoc-gen-dart
- nordvpn
- plezy
- proxypin
- piliplus
- onyx
- quartoMinimal
- musicpod
- quarkdown
- r2modman
- quickgui
- quarto
- python314Packages.otter-grader
- recon
- server-box
- saber
- shopware-cli
- serverpod_cli
- rstudioServerWrapper
- simple-live-app
- rstudio-server
- python313Packages.otter-grader
- sly
- rustdesk-flutter
- vaultwarden-webvault
- vikunja
- unsure
- vikunja-desktop
- sideswap
- voicevox
- webdev
- vscode-runner
- tts-mod-vault
- windsend
- zammad
- yubioath-flutter
- wox

---

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 1m 37s
[parse exception: duplicate export name (at 0:23203)]
Fatal: error parsing wasm (try --debug for more info)
2026-09-13T16:41:46.408618Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/irqa3dbpy5a8gv7dddn9l5ylj3wdzj4z-binaryen-132/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-a2e993a0fc94905_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-09-13T16:41:46.408820Z ERROR error from build pipeline</pre>

[`tuliprox` is broken on Hydra as well](https://hydra.nixos.org/job/nixpkgs/unstable/tuliprox.x86_64-linux)
