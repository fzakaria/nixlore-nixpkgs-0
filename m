From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartApplication: add workspace-package-config.py
Date: Tue, 04 Nov 2025 17:37:15 +0000
Message-ID: <454169.c3487273512@nixpkgs.nixlore.dev>
In-Reply-To: <454169@nixpkgs.nixlore.dev>
References: <454169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454169#issuecomment-3487273512
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454169`
Commit: `b483a6f02120dd6e2c2bea3996b1d64feec5012a`

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- flutter324
- flutter327
- flutterPackages-bin.v3_24
- flutterPackages-bin.v3_27
- flutterPackages.v3_24
- flutterPackages.v3_27

  :x: 20 packages failed to build:

- flclash
- flclash.debug
- flclash.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- flutterPackages-source.v3_35 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- libretrack
- libretrack.debug
- libretrack.pubcache
- python312Packages.flet-cli
- python312Packages.flet-cli.dist
- python312Packages.flet-desktop
- python312Packages.flet-desktop.dist
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- wox

  :white_check_mark: 152 packages built:

- adw-gtk3
- ags
- alisthelper
- alisthelper.debug
- alisthelper.pubcache
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- chatmcp
- chatmcp.debug
- chatmcp.pubcache
- convertall
- convertall.debug
- convertall.pubcache
- cosmic-settings-daemon
- dart-sass
- dart-sass.pubcache
- discourse
- discourseAllPlugins
- domine
- domine.pubcache
- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- evolve-core
- evolve-core.debug
- evolve-core.pubcache
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- fluffychat
- fluffychat-web
- fluffychat-web.pubcache
- fluffychat.debug
- fluffychat.pubcache
- flutter (flutter335, flutterPackages-bin.stable, flutterPackages-bin.v3_35, flutterPackages.stable, flutterPackages.v3_35)
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- fvm
- fvm.pubcache
- gitlab
- gitlab-ee
- gopeed
- gopeed.debug
- gopeed.pubcache
- gpt-box
- gpt-box.debug
- gpt-box.pubcache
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
- jhentai
- jhentai.debug
- jhentai.pubcache
- jsonnet
- jsonnet.doc
- kazumi
- kazumi.debug
- kazumi.pubcache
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
- protoc-gen-dart
- protoc-gen-dart.pubcache
- proxypin
- proxypin.debug
- proxypin.pubcache
- python312Packages.flet-web
- python312Packages.flet-web.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- quarto
- quartoMinimal
- r2modman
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
- unsure
- unsure.pubcache
- venera
- venera.debug
- venera.pubcache
- voicevox
- vscode-runner
- vscode-runner.pubcache
- windsend
- windsend.debug
- windsend.pubcache
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `aarch64-linux`

flclash
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:490:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:98:11)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:102:3)
           &lt;asynchronous suspension&gt;

[   +1 ms] Running 1 shutdown hook
[   +4 ms] Shutdown hooks complete
[   +6 ms] exiting with code 1</pre>

flet-client-flutter
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:492:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:98:11)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:99:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[   +1 ms] Shutdown hooks complete
[   +5 ms] exiting with code 1</pre>

libretrack
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:492:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:98:11)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:99:3)
           &lt;asynchronous suspension&gt;

[+1381 ms] Running 1 shutdown hook
[   +2 ms] Shutdown hooks complete
[  +21 ms] exiting with code 1</pre>
