From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flclash: 0.8.87 -> 0.8.90
Date: Sun, 05 Oct 2025 21:37:30 +0000
Message-ID: <445455.c3369347861@nixpkgs.nixlore.dev>
In-Reply-To: <445455@nixpkgs.nixlore.dev>
References: <445455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445455#issuecomment-3369347861
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445455`
Commit: [`723ae06070ecbbf5cb0e1bdb1c89a87fc9264a63`](https://github.com/NixOS/nixpkgs/commit/723ae06070ecbbf5cb0e1bdb1c89a87fc9264a63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/723ae06070ecbbf5cb0e1bdb1c89a87fc9264a63..pull/445455/head))
Merge: [`38108ac4335710105c27402245d4c8e371aa7f45`](https://github.com/NixOS/nixpkgs/commit/38108ac4335710105c27402245d4c8e371aa7f45)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18264067601

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- flclash
- flclash.debug
- flclash.pubcache

---

Error logs: `x86_64-linux`

flclash
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:499:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:438:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:98:11)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:101:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[   +2 ms] Shutdown hooks complete
[   +3 ms] exiting with code 1</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- flclash
- flclash.debug
- flclash.pubcache

---

Error logs: `aarch64-linux`

flclash
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:499:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:438:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:98:11)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:101:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[   +1 ms] Shutdown hooks complete
[   +2 ms] exiting with code 1</pre>
