From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: 3.41.5 -> 3.41.6
Date: Mon, 30 Mar 2026 04:48:18 +0000
Message-ID: <504881.c4152151203@nixpkgs.nixlore.dev>
In-Reply-To: <504881@nixpkgs.nixlore.dev>
References: <504881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504881#issuecomment-4152151203
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504881`
Commit: `27dfede99da61fd1ead9d4a2fa92bc9c242e83d2`

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- alisthelper
- mangayomi
- piliplus
- server-box
- tts-mod-vault
- windsend
- yubioath-flutter

  :white_check_mark: 6 packages built:

- convertall
- flutter (flutter341, flutterPackages-bin.stable, flutterPackages-bin.v3_41, flutterPackages.stable, flutterPackages.v3_41)
- flutterPackages-source.v3_41 (flutterPackages-source.stable)
- hover
- pana
- venera

---

Error logs: `aarch64-linux`

alisthelper
<pre>  &lt;asynchronous suspension&gt;
  #8      kernelForProgramInternal.&lt;anonymous closure&gt; (package:front_end/src/api_prototype/kernel_generator.dart:73)
  &lt;asynchronous suspension&gt;
  #9      CompilerContext.clear (package:front_end/src/base/compiler_context.dart:92)
  &lt;asynchronous suspension&gt;
  #10     kernelForProgramInternal (package:front_end/src/api_prototype/kernel_generator.dart:72)
  &lt;asynchronous suspension&gt;
  #11     kernelForProgram (package:front_end/src/api_prototype/kernel_generator.dart:51)
  &lt;asynchronous suspension&gt;
  #12     compileToKernel.&lt;anonymous closure&gt; (package:vm/kernel_front_end.dart:683)
  &lt;asynchronous suspension&gt;
  #13     CompilerContext.clear (package:front_end/src/base/compiler_context.dart:92)
  &lt;asynchronous suspension&gt;
  #14     compileToKernel (package:vm/kernel_front_end.dart:679)
  &lt;asynchronous suspension&gt;
  #15     runCompiler (package:vm/kernel_front_end.dart:447)
  &lt;asynchronous suspension&gt;
  #16     main (file:///b/s/w/ir/x/w/sdk/pkg/vm/bin/gen_kernel.dart:34)
  &lt;asynchronous suspension&gt;
E Failed to compile build script. Check builder definitions and generated script .dart_tool/build/entrypoint/build.dart.</pre>

mangayomi
<pre>           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:491:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     FlutterCommandRunner.run.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:307:33)
           &lt;asynchronous suspension&gt;
           #11     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #12     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #13     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[   +2 ms] Running 1 shutdown hook
[   +4 ms] Shutdown hooks complete
[   +3 ms] exiting with code 1</pre>

piliplus
<pre>           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:491:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     FlutterCommandRunner.run.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:307:33)
           &lt;asynchronous suspension&gt;
           #11     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #12     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #13     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[   +1 ms] Running 1 shutdown hook
[  +16 ms] Shutdown hooks complete
[   +3 ms] exiting with code 1</pre>

server-box
<pre>           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:491:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     FlutterCommandRunner.run.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:307:33)
           &lt;asynchronous suspension&gt;
           #11     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #12     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #13     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[   +3 ms] Shutdown hooks complete
[   +3 ms] exiting with code 1</pre>

tts-mod-vault
<pre>           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:491:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     FlutterCommandRunner.run.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:307:33)
           &lt;asynchronous suspension&gt;
           #11     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #12     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #13     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[   +1 ms] Running 1 shutdown hook
[   +4 ms] Shutdown hooks complete
[  +18 ms] exiting with code 1</pre>

windsend
<pre>           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:491:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     FlutterCommandRunner.run.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:307:33)
           &lt;asynchronous suspension&gt;
           #11     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #12     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #13     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[   +3 ms] Shutdown hooks complete
[  +17 ms] exiting with code 1</pre>

yubioath-flutter
<pre>           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:491:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     FlutterCommandRunner.run.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:307:33)
           &lt;asynchronous suspension&gt;
           #11     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #12     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #13     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[   +1 ms] Running 1 shutdown hook
[  +11 ms] Shutdown hooks complete
[  +11 ms] exiting with code 1</pre>
