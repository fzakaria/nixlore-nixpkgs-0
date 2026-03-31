From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Tue, 31 Mar 2026 15:03:10 +0000
Message-ID: <485812.c4163323365@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4163323365
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485812`
Commit: [`cebab056b44e0fc3885c392604d16fce2df9af68`](https://github.com/NixOS/nixpkgs/commit/cebab056b44e0fc3885c392604d16fce2df9af68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cebab056b44e0fc3885c392604d16fce2df9af68..pull/485812/head))
Merge: [`d024fad12ce4e510b89ee66b0802f34335c9a757`](https://github.com/NixOS/nixpkgs/commit/d024fad12ce4e510b89ee66b0802f34335c9a757)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/23801102511

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- animeko
- jetbrains.idea-oss
- jetbrains.pycharm-oss

  :white_check_mark: 18 packages built:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea
- jetbrains.jcef
- jetbrains.jdk
- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef.debug
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm

---

Error logs: `x86_64-linux`

animeko
<pre>
For more details see https://docs.gradle.org/8.14.4/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build
Calculating task graph as no cached configuration is available for tasks: createReleaseDistributable

FAILURE: Build failed with an exception.

* What went wrong:
25.0.2

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 58s
Configuration cache entry stored.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- jetbrains.idea-oss
- jetbrains.pycharm-oss

  :white_check_mark: 18 packages built:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea
- jetbrains.jcef
- jetbrains.jdk
- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef.debug
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
