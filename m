From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Mon, 30 Mar 2026 20:24:00 +0000
Message-ID: <500309.c4157950024@nixpkgs.nixlore.dev>
In-Reply-To: <500309@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#issuecomment-4157950024
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500309`
Commit: `77cf3e9f855c10c6869ffac313e85353bb9e90ba`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- rstudio
- rstudioWrapper

  :x: 4 packages failed to build:

- fluffychat-web
- mealie
- shopware-cli
- vikunja

  :white_check_mark: 82 packages built:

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
[        ] Shutdown hooks complete
[  +12 ms] exiting with code 1</pre>

shopware-cli
<pre>Building subPackage ./internal/twigparser
Building subPackage ./internal/verifier
Building subPackage ./internal/verifier/admintwiglinter
Building subPackage ./logging
Building subPackage ./scripts
Building subPackage ./shop
buildPhase completed in 3 minutes 5 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
# github.com/shopware/shopware-cli/cmd/project.test
cannot find package . (using -importcfg)
cannot find package . (using -importcfg)
cannot find package . (using -importcfg)
cannot find package . (using -importcfg)
cannot find package . (using -importcfg)
cannot find package . (using -importcfg)
cannot find package . (using -importcfg)
/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/pkg/tool/linux_arm64/link: cannot open file : open : no such file or directory
FAIL	github.com/shopware/shopware-cli/cmd/project [build failed]
FAIL</pre>

vikunja
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/4j8jspf112mmdmmxyw4x9qk3ar4has6b-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/bin/go build -v=false -tags osusergo  -ldflags -s -w -X &quot;code.vikunja.io/api/pkg/version.Version=2.2.2&quot; -X &quot;main.Tags=osusergo &quot; -o vikunja

# github.com/aws/aws-sdk-go-v2/service/s3/internal/customizations
vendor/github.com/aws/aws-sdk-go-v2/service/s3/internal/customizations/process_arn_resource.go:14:2: could not import github.com/aws/aws-sdk-go-v2/internal/v4a (can&#x27;t find export data (bufio: buffer full))
Error: exit status 1</pre>
