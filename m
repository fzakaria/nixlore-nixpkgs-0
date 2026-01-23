From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scenic-view: use Gradle 8
Date: Fri, 23 Jan 2026 23:20:46 +0000
Message-ID: <482815.c3792986727@nixpkgs.nixlore.dev>
In-Reply-To: <482815@nixpkgs.nixlore.dev>
References: <482815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482815#issuecomment-3792986727
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482815`
Commit: [`21b66978c5f082dd4ccd843f2efc85f32966176a`](https://github.com/NixOS/nixpkgs/commit/21b66978c5f082dd4ccd843f2efc85f32966176a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21b66978c5f082dd4ccd843f2efc85f32966176a..pull/482815/head))
Merge: [`bc7df672234070fb6a5d5d100c0955549ce137e0`](https://github.com/NixOS/nixpkgs/commit/bc7df672234070fb6a5d5d100c0955549ce137e0)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21304395522

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scenic-view

---
### `aarch64-linux`

  :x: 1 package failed to build:

- scenic-view

---

Error logs: `aarch64-linux`

scenic-view
<pre>     Searched in the following locations:
         https://repo.maven.apache.org/maven2/org/openjfx/javafx-graphics/17/javafx-graphics-17-linux-aarch64.jar
   &gt; Could not find javafx-base-17-linux-aarch64.jar (org.openjfx:javafx-base:17).
     Searched in the following locations:
         https://repo.maven.apache.org/maven2/org/openjfx/javafx-base/17/javafx-base-17-linux-aarch64.jar

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 8s
1 actionable task: 1 executed</pre>
