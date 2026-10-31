From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Sat, 31 Oct 2026 22:44:32 +0000
Message-ID: <562933.c6550139840@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#issuecomment-6550139840
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562933`
Commit: `44208fdf5eff5a4d2c720e8cacf1e1a24c0cd2f7`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- redisinsight
- rstudioWrapper
- rstudio

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- tuliprox

  ✅ 103 packages built:

- adw-gtk3
- bluebubbles
- butterfly
- caelestia-cli
- caelestia-shell
- chameleonultragui
- commet-chat
- convertall
- cosmic-settings-daemon
- cwtch-ui
- dart (dart-source)
- dart-bin
- dart-sass
- dartHooks.dartFixupHook
- dart_frog_cli
- domine
- badgemagic-app
- alisthelper
- duplicati
- firmware-updater
- bazarr
- fladder
- bitwarden-desktop
- bitfocus-companion
- flet-client-flutter
- flutter (flutter347, flutterPackages-bin.stable, flutterPackages.stable, flutterPackages-bin.v3_47, flutterPackages.v3_47)
- ente-auth
- finamp
- fluffychat
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- flutter335 (flutterPackages-bin.v3_35, flutterPackages.v3_35)
- flutter338 (flutterPackages-bin.v3_38, flutterPackages.v3_38)
- flutter341 (flutterPackages-bin.v3_41, flutterPackages.v3_41)
- flutter344 (flutterPackages-bin.v3_44, flutterPackages.v3_44)
- fluffychat-web
- fvm
- gitbutler
- homer
- hover
- jaspr_cli
- jekyll
- gitlab-ee
- gopeed
- jsonnet
- intiface-central
- interstellar
- kazumi
- gitlab
- materia-theme-transparent
- localsend
- jellyflix
- melos
- misskey
- mono_repo
- mangayomi
- n8n
- kelivo
- libretrack
- mealie
- musicpod
- nordvpn
- oneanime
- pana
- nixpkgs-manual
- mhabit
- peertube
- protoc-gen-dart
- onyx
- pied
- proxypin
- piliplus
- plezy
- quartoMinimal
- quarkdown
- r2modman
- quickgui
- recon
- python314Packages.otter-grader
- rstudioServerWrapper
- quarto
- rustdesk-flutter
- serverpod_cli
- shopware-cli
- saber
- python313Packages.otter-grader
- paperless-ngx
- sideswap
- sly
- server-box
- vaultwarden-webvault
- vikunja
- unsure
- rstudio-server
- vscode-runner
- vikunja-desktop
- webdev
- simple-live-app
- voicevox
- tts-mod-vault
- zammad
- windsend
- yubioath-flutter

---

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 1m 34s
[parse exception: duplicate export name (at 0:23267)]
Fatal: error parsing wasm (try --debug for more info)
2026-10-31T19:18:32.864858Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/fh17vmid459yaw9k71fgqlww55ns56bh-binaryen-133/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-31815d82271bf73c_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-10-31T19:18:32.865161Z ERROR error from build pipeline</pre>

[`tuliprox` is broken on Hydra as well](https://hydra.nixos.org/job/nixpkgs/unstable/tuliprox.x86_64-linux)
