From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Thu, 09 Apr 2026 03:43:24 +0000
Message-ID: <485812.c4211317677@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4211317677
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485812`
Commit: `a0b297630fb12fe04599ea980f2b2e518dde820e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- animeko

  :white_check_mark: 25 packages built:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea
- jetbrains.idea-oss
- jetbrains.jcef
- jetbrains.jcef-21
- jetbrains.jdk
- jetbrains.jdk-21
- jetbrains.jdk-21.debug
- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef-21
- jetbrains.jdk-no-jcef-21.debug
- jetbrains.jdk-no-jcef.debug
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.pycharm-oss
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm

---

Error logs: `x86_64-linux`

animeko
<pre>* What went wrong:
Execution failed for task &#x27;:app:shared:app-platform:compileKotlinDesktop&#x27;.
&gt; A failure occurred while executing org.jetbrains.kotlin.compilerRunner.GradleCompilerRunnerWithWorkers$GradleKotlinCompilerWorkAction
   &gt; Compilation error. See log for more details

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 5m 43s
245 actionable tasks: 245 executed
Configuration cache entry stored.</pre>
