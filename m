From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Fri, 03 Apr 2026 18:13:45 +0000
Message-ID: <500309.c4184607830@nixpkgs.nixlore.dev>
In-Reply-To: <500309@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#issuecomment-4184607830
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500309`
Commit: `fe90d5a666a4d649ddb35bf6d617bf5e98be777c`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- rstudio
- rstudioWrapper

  :x: 3 packages failed to build:

- fluffychat-web
- shopware-cli
- vikunja

  :white_check_mark: 83 packages built:

- adw-gtk3
- ags
- alisthelper
- badgemagic-app
- bitwarden-desktop
- bluebubbles
- butterfly
- chatmcp
- convertall
- cosmic-settings-daemon
- dart (dart-source)
- dart-sass
- discourse
- discourseAllPlugins
- domine
- ente-auth
- feishin
- firmware-updater
- fladder
- flclash
- flet-client-flutter
- fluffychat
- flutter (flutter341, flutterPackages-source.stable, flutterPackages-source.v3_41, flutterPackages.stable, flutterPackages.v3_41)
- flutter329 (flutterPackages-bin.v3_29)
- flutter332 (flutterPackages-bin.v3_32)
- flutter335 (flutterPackages-bin.v3_35)
- flutter338 (flutterPackages-bin.v3_38)
- flutterPackages-bin.v3_41 (flutterPackages-bin.stable)
- fvm
- gitbutler
- gitlab
- gitlab-ee
- gopeed
- homer
- hover
- hyprpanel
- interstellar
- intiface-central
- jekyll
- jellyflix
- jsonnet
- kazumi
- libretrack
- localsend
- mangayomi
- mealie
- melos
- mhabit
- musicpod
- oneanime
- onyx
- pana
- peertube
- pied
- piliplus
- plezy
- protoc-gen-dart
- proxypin
- quarto
- quartoMinimal
- r2modman
- recon
- redisinsight
- rstudio-server
- rstudioServerWrapper
- rustdesk-flutter
- saber
- server-box
- serverpod_cli
- sideswap
- simple-live-app
- sly
- tts-mod-vault
- tuliprox
- unsure
- vaultwarden-webvault
- venera
- vikunja-desktop
- voicevox
- vscode-runner
- windsend
- wox
- yubioath-flutter

---

Error logs: `aarch64-linux`

fluffychat-web
<pre>           &lt;asynchronous suspension&gt;
           #5      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #6      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:482:9)
           &lt;asynchronous suspension&gt;
           #7      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #8      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:422:5)
           &lt;asynchronous suspension&gt;
           #9      run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #10     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #11     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[   +1 ms] Shutdown hooks complete
[  +16 ms] exiting with code 1</pre>

shopware-cli
<pre>Building subPackage ./internal/packagist
Building subPackage ./internal/phpexec
Building subPackage ./internal/phplint
Building subPackage ./internal/spdx
Building subPackage ./internal/system
Building subPackage ./internal/table
Building subPackage ./internal/twigparser
Building subPackage ./internal/verifier
Building subPackage ./internal/verifier/admintwiglinter
Building subPackage ./logging
Building subPackage ./scripts
Building subPackage ./shop
buildPhase completed in 1 minutes 40 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/shopware/shopware-cli/cmd/project	0.244s
# github.com/evanw/esbuild/pkg/api
vendor/github.com/evanw/esbuild/pkg/api/api_impl.go:36:2: could not import github.com/evanw/esbuild/internal/linker (can&#x27;t find export data (bufio: buffer full))
FAIL	github.com/shopware/shopware-cli/extension [build failed]
FAIL</pre>

vikunja
<pre>ok  	code.vikunja.io/api/pkg/modules/migration/microsoft-todo	0.051s	coverage: 31.6% of statements
ok  	code.vikunja.io/api/pkg/modules/migration/ticktick	0.075s	coverage: 57.9% of statements
ok  	code.vikunja.io/api/pkg/modules/migration/todoist	0.053s	coverage: 0.8% of statements
ok  	code.vikunja.io/api/pkg/modules/migration/trello	0.042s	coverage: 1.0% of statements
ok  	code.vikunja.io/api/pkg/modules/migration/vikunja-file	0.228s	coverage: 64.5% of statements
ok  	code.vikunja.io/api/pkg/notifications	0.134s	coverage: 75.1% of statements
	code.vikunja.io/api/pkg/plugins		coverage: 0.0% of statements
	code.vikunja.io/api/pkg/red		coverage: 0.0% of statements
	code.vikunja.io/api/pkg/routes		coverage: 0.0% of statements
	code.vikunja.io/api/pkg/routes/api/v1		coverage: 0.0% of statements
ok  	code.vikunja.io/api/pkg/routes/caldav	0.278s	coverage: 19.5% of statements
	code.vikunja.io/api/pkg/swagger		coverage: 0.0% of statements
ok  	code.vikunja.io/api/pkg/user	1.324s	coverage: 39.9% of statements
ok  	code.vikunja.io/api/pkg/utils	0.019s	coverage: 39.4% of statements
	code.vikunja.io/api/pkg/version		coverage: 0.0% of statements
?   	code.vikunja.io/api/pkg/web	[no test files]
	code.vikunja.io/api/pkg/web/handler		coverage: 0.0% of statements
ok  	code.vikunja.io/api/pkg/webtests	0.057s
FAIL
Error: exit status 1</pre>
