From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasm-pack: 0.13.1 -> 0.14.0, adopt
Date: Sat, 18 Apr 2026 21:29:19 +0000
Message-ID: <511209.c4274596652@nixpkgs.nixlore.dev>
In-Reply-To: <511209@nixpkgs.nixlore.dev>
References: <511209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511209#issuecomment-4274596652
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511209`
Commit: [`2eb86626b3e5142a9984ae79264b4e534a7e5c8c`](https://github.com/NixOS/nixpkgs/commit/2eb86626b3e5142a9984ae79264b4e534a7e5c8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2eb86626b3e5142a9984ae79264b4e534a7e5c8c..pull/511209/head))
Merge: [`29a945770fc7b2614461cb4e35b3853bf2716629`](https://github.com/NixOS/nixpkgs/commit/29a945770fc7b2614461cb4e35b3853bf2716629)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24611845719

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fluffychat-web
- fluffychat-web.pubcache

  :white_check_mark: 15 packages built:

- ente-desktop
- ente-web
- graphite
- lldap
- lldap-cli
- pagefind
- perseus-cli
- rauthy
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tpsecore
- wasm-pack
- yaak

---

Error logs: `x86_64-linux`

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
[  +17 ms] exiting with code 1</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fluffychat-web
- fluffychat-web.pubcache

  :white_check_mark: 15 packages built:

- ente-desktop
- ente-web
- graphite
- lldap
- lldap-cli
- pagefind
- perseus-cli
- rauthy
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tpsecore
- wasm-pack
- yaak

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

[   +2 ms] Running 1 shutdown hook
[        ] Shutdown hooks complete
[  +13 ms] exiting with code 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 9 packages built:

- ente-web
- pagefind
- perseus-cli
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- wasm-pack
- yaak

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 9 packages built:

- ente-web
- pagefind
- perseus-cli
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- wasm-pack
- yaak
