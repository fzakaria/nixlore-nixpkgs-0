From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rauthy: 0.34.3 -> 0.35.1
Date: Wed, 22 Apr 2026 11:26:43 +0000
Message-ID: <509512.c4295773355@nixpkgs.nixlore.dev>
In-Reply-To: <509512@nixpkgs.nixlore.dev>
References: <509512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509512#issuecomment-4295773355
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509512`
Commit: [`6460b401ddd945e55072c52a4d4425403840bb5a`](https://github.com/NixOS/nixpkgs/commit/6460b401ddd945e55072c52a4d4425403840bb5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6460b401ddd945e55072c52a4d4425403840bb5a..pull/509512/head))
Merge: [`a31d2f9b580c7b9864c6e7b2ca77f129ff8729bb`](https://github.com/NixOS/nixpkgs/commit/a31d2f9b580c7b9864c6e7b2ca77f129ff8729bb)

Logs: https://github.com/ungeskriptet/nixpkgs-review-gha/actions/runs/24764625381

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fluffychat-web
- fluffychat-web.pubcache

  :white_check_mark: 27 packages built:

- dioxus-cli
- ente-desktop
- ente-web
- graphite
- idmail
- lldap
- lldap-cli
- pagefind
- rauthy
- stalwart-webadmin
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tpsecore
- tuliprox
- wasm-bindgen-cli_0_2_100
- wasm-bindgen-cli_0_2_104
- wasm-bindgen-cli_0_2_105
- wasm-bindgen-cli_0_2_106
- wasm-bindgen-cli_0_2_108
- wasm-bindgen-cli_0_2_114
- wasm-bindgen-cli_0_2_115
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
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
[   +7 ms] Shutdown hooks complete
[  +24 ms] exiting with code 1</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fluffychat-web
- fluffychat-web.pubcache

  :white_check_mark: 27 packages built:

- dioxus-cli
- ente-desktop
- ente-web
- graphite
- idmail
- lldap
- lldap-cli
- pagefind
- rauthy
- stalwart-webadmin
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tpsecore
- tuliprox
- wasm-bindgen-cli_0_2_100
- wasm-bindgen-cli_0_2_104
- wasm-bindgen-cli_0_2_105
- wasm-bindgen-cli_0_2_106
- wasm-bindgen-cli_0_2_108
- wasm-bindgen-cli_0_2_114
- wasm-bindgen-cli_0_2_115
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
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

[        ] Running 1 shutdown hook
[   +3 ms] Shutdown hooks complete
[  +16 ms] exiting with code 1</pre>

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 21 packages built:

- dioxus-cli
- ente-web
- idmail
- pagefind
- stalwart-webadmin
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tuliprox
- wasm-bindgen-cli_0_2_100
- wasm-bindgen-cli_0_2_104
- wasm-bindgen-cli_0_2_105
- wasm-bindgen-cli_0_2_106
- wasm-bindgen-cli_0_2_108
- wasm-bindgen-cli_0_2_114
- wasm-bindgen-cli_0_2_115
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
- yaak

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 21 packages built:

- dioxus-cli
- ente-web
- idmail
- pagefind
- stalwart-webadmin
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tuliprox
- wasm-bindgen-cli_0_2_100
- wasm-bindgen-cli_0_2_104
- wasm-bindgen-cli_0_2_105
- wasm-bindgen-cli_0_2_106
- wasm-bindgen-cli_0_2_108
- wasm-bindgen-cli_0_2_114
- wasm-bindgen-cli_0_2_115
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
- yaak
