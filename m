From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyguard: 2.3.3 -> 2.3.4
Date: Sat, 07 Feb 2026 20:09:08 +0000
Message-ID: <488073.c3865210409@nixpkgs.nixlore.dev>
In-Reply-To: <488073@nixpkgs.nixlore.dev>
References: <488073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488073#issuecomment-3865210409
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488073`
Commit: [`a0db00623d93121bdcd9753124e5ad899d922af5`](https://github.com/NixOS/nixpkgs/commit/a0db00623d93121bdcd9753124e5ad899d922af5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0db00623d93121bdcd9753124e5ad899d922af5..pull/488073/head))
Merge: [`cb723d9ccfb753edaf16af1a76544c10c11c544a`](https://github.com/NixOS/nixpkgs/commit/cb723d9ccfb753edaf16af1a76544c10c11c544a)

Logs: https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/21785966525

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
   &gt; Could not find org.jetbrains.compose.desktop:desktop-jvm-linux-arm64:1.11.0-alpha02.
     Required by:
         project &#x27;:common&#x27;

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 2m 17s
31 actionable tasks: 31 executed</pre>
