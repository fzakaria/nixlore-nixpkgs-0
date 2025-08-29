From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] butterfly: 2.3.3 -> 2.3.4
Date: Fri, 29 Aug 2025 19:33:20 +0000
Message-ID: <438312.c3238032654@nixpkgs.nixlore.dev>
In-Reply-To: <438312@nixpkgs.nixlore.dev>
References: <438312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438312#issuecomment-3238032654
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438312`
Commit: `c62839fce94828d6ab9c0809733d931668703eff`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- butterfly
- butterfly.debug
- butterfly.pubcache

---

Error logs: `x86_64-linux`

butterfly
<pre>butterfly> [        ] [+7867 ms] lib/api/file_system.dart:188:5: Error: No named parameter with the name 'useIsolates'.
butterfly> [        ] [   +1 ms]     useIsolates: true,
butterfly> [        ] [        ]     ^^^^^^^^^^^
butterfly> [        ] [        ] /nix/store/2cdx7scs6rkz50ww54zl9z6jdg5rzh21-pub-lw_file_system-1.0.0/packages/lw_file_system/lib/src/api/typed.dart:49:11: Context: Found this candidate, but the arguments don't match.
butterfly> [        ] [        ]   factory TypedDirectoryFileSystem.build(
butterfly> [        ] [        ]           ^^^^^
butterfly> [        ] [+14706 ms] Persisting file store
butterfly> [        ] [   +6 ms] Done persisting file store
butterfly> [        ] [   +7 ms] Target kernel_snapshot_program failed: Exception
butterfly> [        ]            #0      KernelSnapshot.build (package:flutter_tools/src/build_system/targets/common.dart:285:7)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #1      _BuildInstance._invokeInternal (package:flutter_tools/src/build_system/build_system.dart:873:9)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #2      Future.wait.<anonymous closure> (dart:async/future.dart:525:21)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #3      _BuildInstance.invokeTarget (package:flutter_tools/src/build_system/build_system.dart:811:32)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #4      Future.wait.<anonymous closure> (dart:async/future.dart:525:21)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #5      _BuildInstance.invokeTarget (package:flutter_tools/src/build_system/build_system.dart:811:32)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #6      Future.wait.<anonymous closure> (dart:async/future.dart:525:21)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #7      _BuildInstance.invokeTarget (package:flutter_tools/src/build_system/build_system.dart:811:32)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #8      FlutterBuildSystem.build (package:flutter_tools/src/build_system/build_system.dart:629:16)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #9      AssembleCommand.runCommand (package:flutter_tools/src/commands/assemble.dart:346:32)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #10     FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1563:27)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #11     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #12     CommandRunner.runCommand (package:args/command_runner.dart:212:13)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #13     FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:490:9)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #14     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #15     FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #16     run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:98:11)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #17     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #18     main (package:flutter_tools/executable.dart:102:3)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ] [  +10 ms] "flutter assemble" took 50,899ms.
butterfly> [        ] [  +25 ms]
butterfly> [        ]            #0      throwToolExit (package:flutter_tools/src/base/common.dart:34:3)
butterfly> [        ]            #1      AssembleCommand.runCommand (package:flutter_tools/src/commands/assemble.dart:365:7)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #2      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1563:27)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #3      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #4      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #5      FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:490:9)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #6      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #7      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #8      run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:98:11)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #9      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ]            #10     main (package:flutter_tools/executable.dart:102:3)
butterfly> [        ]            <asynchronous suspension>
butterfly> [        ] [        ] Running 1 shutdown hook
butterfly> [   +1 ms] [        ] Shutdown hooks complete
butterfly> [        ] [   +5 ms] exiting with code 1
butterfly> [        ] ninja: build stopped: subcommand failed.
butterfly> [   +9 ms] Building Linux application... (completed in 55.2s)
butterfly> [   +1 ms] "flutter linux" took 129,335ms.
butterfly> [  +21 ms] Build process failed
butterfly> [        ]
butterfly>            #0      throwToolExit (package:flutter_tools/src/base/common.dart:34:3)
butterfly>            #1      _runBuild (package:flutter_tools/src/linux/build_linux.dart:215:5)
butterfly>            <asynchronous suspension>
butterfly>            #2      buildLinux (package:flutter_tools/src/linux/build_linux.dart:96:5)
butterfly>            <asynchronous suspension>
butterfly>            #3      BuildLinuxCommand.runCommand (package:flutter_tools/src/commands/build_linux.dart:90:5)
butterfly>            <asynchronous suspension>
butterfly>            #4      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1563:27)
butterfly>            <asynchronous suspension>
butterfly>            #5      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
butterfly>            <asynchronous suspension>
butterfly>            #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
butterfly>            <asynchronous suspension>
butterfly>            #7      FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:490:9)
butterfly>            <asynchronous suspension>
butterfly>            #8      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
butterfly>            <asynchronous suspension>
butterfly>            #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
butterfly>            <asynchronous suspension>
butterfly>            #10     run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:98:11)
butterfly>            <asynchronous suspension>
butterfly>            #11     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
butterfly>            <asynchronous suspension>
butterfly>            #12     main (package:flutter_tools/executable.dart:102:3)
butterfly>            <asynchronous suspension>
butterfly>
butterfly>
butterfly> [        ] Running 1 shutdown hook
butterfly> [   +2 ms] Shutdown hooks complete
butterfly> [   +3 ms] exiting with code 1
</pre>
