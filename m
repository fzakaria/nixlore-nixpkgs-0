From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.6.0 -> 2.7.2
Date: Thu, 25 Jun 2026 06:42:22 +0000
Message-ID: <534196.c4796567142@nixpkgs.nixlore.dev>
In-Reply-To: <534196@nixpkgs.nixlore.dev>
References: <534196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534196#issuecomment-4796567142
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534196`
Commit: [`94653960ade4661067c438a732e3e55a986f63a2`](https://github.com/NixOS/nixpkgs/commit/94653960ade4661067c438a732e3e55a986f63a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94653960ade4661067c438a732e3e55a986f63a2..pull/534196/head))
Merge: [`5c75a89c405b4ded476b4421ff19b852eb2ef86a`](https://github.com/NixOS/nixpkgs/commit/5c75a89c405b4ded476b4421ff19b852eb2ef86a)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/28151075775

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- fluffychat
- fluffychat-web
- fluffychat-web.pubcache
- fluffychat.debug
- fluffychat.pubcache

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- fluffychat
- fluffychat.debug
- fluffychat.pubcache

  :white_check_mark: 2 packages built:

- fluffychat-web
- fluffychat-web.pubcache

---

Error logs: `aarch64-linux`

fluffychat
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
[   +2 ms] Shutdown hooks complete
[   +2 ms] exiting with code 1</pre>
