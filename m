From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Tue, 15 Sep 2026 22:28:51 +0000
Message-ID: <562933.c5688952289@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#issuecomment-5688952289
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562933`
Commit: `3669eca1ee5cabedb3800c558d1676e92a638ae8`

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- redisinsight
- rstudio
- rstudioWrapper

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- quarkdown
- tuliprox

  :white_check_mark: 96 packages built:

- adw-gtk3
- ags
- alisthelper
- badgemagic-app
- bazarr
- bitfocus-companion
- bitwarden-desktop
- bluebubbles
- butterfly
- caelestia-cli
- caelestia-shell
- chameleonultragui
- commet-chat
- convertall
- cosmic-settings-daemon
- dart (dart-source)
- dart-bin
- dart-sass
- dartHooks.dartFixupHook
- dart_frog_cli
- domine
- ente-auth
- firmware-updater
- fladder
- flet-client-flutter
- flutter (flutter347, flutterPackages-bin.stable, flutterPackages-bin.v3_47, flutterPackages.stable, flutterPackages.v3_47)
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- flutter335 (flutterPackages-bin.v3_35, flutterPackages.v3_35)
- flutter338 (flutterPackages-bin.v3_38, flutterPackages.v3_38)
- flutter341 (flutterPackages-bin.v3_41, flutterPackages.v3_41)
- flutter344 (flutterPackages-bin.v3_44, flutterPackages.v3_44)
- fvm
- gitbutler
- gitlab
- gitlab-ee
- gopeed
- homer
- hover
- interstellar
- intiface-central
- jaspr_cli
- jekyll
- jellyflix
- jsonnet
- kazumi
- kelivo
- libretrack
- localsend
- mangayomi
- mealie
- melos
- mhabit
- misskey
- mono_repo
- musicpod
- n8n
- nixpkgs-manual
- nordvpn
- oneanime
- onyx
- pana
- peertube
- pied
- piliplus
- plezy
- protoc-gen-dart
- proxypin
- python313Packages.otter-grader
- python314Packages.otter-grader
- quarto
- quartoMinimal
- r2modman
- recon
- rstudio-server
- rstudioServerWrapper
- rustdesk-flutter
- saber
- server-box
- serverpod_cli
- shopware-cli
- sideswap
- simple-live-app
- sly
- tts-mod-vault
- unsure
- vaultwarden-webvault
- vikunja
- vikunja-desktop
- voicevox
- vscode-runner
- webdev
- windsend
- wox
- yubioath-flutter
- zammad

---

quarkdown
<pre>	at org.gradle.launcher.cli.NativeServicesInitializingAction.execute(NativeServicesInitializingAction.java:27)
	at org.gradle.launcher.cli.ExceptionReportingAction.execute(ExceptionReportingAction.java:41)
	at org.gradle.launcher.cli.ExceptionReportingAction.execute(ExceptionReportingAction.java:26)
	at org.gradle.launcher.cli.DefaultCommandLineActionFactory$WithLogging.execute(DefaultCommandLineActionFactory.java:483)
	at org.gradle.launcher.Main.doAction(Main.java:35)
	at org.gradle.launcher.bootstrap.EntryPoint.run(EntryPoint.java:52)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at org.gradle.launcher.bootstrap.ProcessBootstrap.runNoExit(ProcessBootstrap.java:72)
	at org.gradle.launcher.bootstrap.ProcessBootstrap.run(ProcessBootstrap.java:39)
	at org.gradle.launcher.GradleMain.main(GradleMain.java:31)

&gt; Task :quarkdown-quarkdoc-reader:compileKotlin
Caching disabled for BuildToolsApiClasspathEntrySnapshotTransform: /build/tmp.Y8WeaFqhpc/caches/modules-2/files-2.1/org.jetbrains.kotlin/kotlin-stdlib/2.1.20/aa8ca79cd50578314f6d1180c47cbe14c0fee567/kotlin-stdlib-2.1.20.jar because:
  Build cache is disabled
Caching disabled for BuildToolsApiClasspathEntrySnapshotTransform: /build/tmp.Y8WeaFqhpc/caches/modules-2/files-2.1/org.jetbrains/annotations/13.0/919f0dfe192fb4e063e7dacadee7f8bb9a2672a9/annotations-13.0.jar because:
  Build cache is disabled
Caching disabled for BuildToolsApiClasspathEntrySnapshotTransform: /build/tmp.Y8WeaFqhpc/caches/modules-2/files-2.1/org.jsoup/jsoup/1.20.1/769377896610be1736f8d6d51fc52a6042d1ce82/jsoup-1.20.1.jar because:
  Build cache is disabled</pre>

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 3m 50s
[parse exception: duplicate export name (at 0:23522)]
Fatal: error parsing wasm (try --debug for more info)
2026-09-15T21:36:42.449478Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/22vb0jnc8czwswa128w23diiiyx7g7cw-binaryen-132/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-74fda62b4d3fd437_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-09-15T21:36:42.453995Z ERROR error from build pipeline</pre>
