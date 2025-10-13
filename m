From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keyguard: 1.15.0 -> 1.15.2
Date: Mon, 13 Oct 2025 04:33:45 +0000
Message-ID: <451551.c3395825645@nixpkgs.nixlore.dev>
In-Reply-To: <451551@nixpkgs.nixlore.dev>
References: <451551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451551#issuecomment-3395825645
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451551`
Commit: [`31464936bc24f86e928fdba7ff2c263840419e75`](https://github.com/NixOS/nixpkgs/commit/31464936bc24f86e928fdba7ff2c263840419e75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31464936bc24f86e928fdba7ff2c263840419e75..pull/451551/head))
Merge: [`14b21a4850456b93ba1d369933391e10fc6ca6d9`](https://github.com/NixOS/nixpkgs/commit/14b21a4850456b93ba1d369933391e10fc6ca6d9)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/18455023320

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keyguard

---
### `aarch64-linux`

  :x: 1 package failed to build:

- keyguard

---

Error logs: `aarch64-linux`

keyguard
<pre>Execution failed for task &#x27;:common:compileKotlinDesktop&#x27;.
&gt; Could not resolve all files for configuration &#x27;:common:desktopCompileClasspath&#x27;.
   &gt; Could not find org.jetbrains.compose.desktop:desktop-jvm-linux-arm64:1.10.0-alpha01.
     Required by:
         project :common

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 2m 26s
25 actionable tasks: 25 executed</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
