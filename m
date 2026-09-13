From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Sun, 13 Sep 2026 18:38:31 +0000
Message-ID: <562933.c5655269965@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#issuecomment-5655269965
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562933`
Commit: `ae1c19d0a266c9a677776ec2f5155aa876498f14`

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

  ✅ 102 packages built:

- ags
- bitwarden-desktop
- bluebubbles
- butterfly
- caelestia-cli
- caelestia-shell
- badgemagic-app
- adw-gtk3
- alisthelper
- bitfocus-companion
- chameleonultragui
- dart (dart-source)
- dart-bin
- dart-sass
- dartHooks.dartFixupHook
- dart_frog_cli
- domine
- bazarr
- convertall
- cosmic-settings-daemon
- cwtch-ui
- firmware-updater
- ente-auth
- finamp
- commet-chat
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutter (flutterPackages-bin.stable, flutter347, flutterPackages-bin.v3_47, flutterPackages.stable, flutterPackages.v3_47)
- flet-client-flutter
- fladder
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- fluffychat-web
- flutter335 (flutterPackages-bin.v3_35, flutterPackages.v3_35)
- flutter341 (flutterPackages-bin.v3_41, flutterPackages.v3_41)
- flutter338 (flutterPackages.v3_38, flutterPackages-bin.v3_38)
- fluffychat
- flutter344 (flutterPackages-bin.v3_44, flutterPackages.v3_44)
- fvm
- gitbutler
- homer
- hover
- interstellar
- intiface-central
- jaspr_cli
- jekyll
- jsonnet
- gitlab-ee
- gitlab
- gopeed
- libretrack
- localsend
- melos
- jellyflix
- mealie
- kazumi
- mono_repo
- n8n
- kelivo
- mhabit
- mangayomi
- misskey
- musicpod
- pana
- peertube
- piliplus
- nordvpn
- protoc-gen-dart
- nixpkgs-manual
- oneanime
- pied
- onyx
- plezy
- quartoMinimal
- proxypin
- quarkdown
- r2modman
- python314Packages.otter-grader
- quickgui
- rstudio-server
- quarto
- recon
- serverpod_cli
- shopware-cli
- saber
- sideswap
- rustdesk-flutter
- python313Packages.otter-grader
- sly
- server-box
- vaultwarden-webvault
- vikunja
- unsure
- voicevox
- rstudioServerWrapper
- webdev
- vscode-runner
- vikunja-desktop
- simple-live-app
- tts-mod-vault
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
    Finished `release` profile [optimized] target(s) in 1m 37s
[parse exception: duplicate export name (at 0:23553)]
Fatal: error parsing wasm (try --debug for more info)
2026-09-13T18:28:58.026227Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/irqa3dbpy5a8gv7dddn9l5ylj3wdzj4z-binaryen-132/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-a2e993a0fc94905_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-09-13T18:28:58.026377Z ERROR error from build pipeline</pre>

[`tuliprox` is broken on Hydra as well](https://hydra.nixos.org/job/nixpkgs/unstable/tuliprox.x86_64-linux)
