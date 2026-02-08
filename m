From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyguard: 2.3.3 -> 2.3.4
Date: Sun, 08 Feb 2026 14:01:41 +0000
Message-ID: <488310.c3867236736@nixpkgs.nixlore.dev>
In-Reply-To: <488310@nixpkgs.nixlore.dev>
References: <488310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488310#issuecomment-3867236736
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488310`
Commit: [`13df4e74d9b672f22703e07b6c4055d511aa3096`](https://github.com/NixOS/nixpkgs/commit/13df4e74d9b672f22703e07b6c4055d511aa3096) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13df4e74d9b672f22703e07b6c4055d511aa3096..pull/488310/head))
Merge: [`bad3d077ead36fed84286c634c77bad856ce5d1f`](https://github.com/NixOS/nixpkgs/commit/bad3d077ead36fed84286c634c77bad856ce5d1f)

Logs: https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/21799185501

---
### `x86_64-linux`

  :x: 1 package failed to build:

- keyguard

---

Error logs: `x86_64-linux`

keyguard
<pre>Execution failed for task &#x27;:common:compileKotlinDesktop&#x27;.
&gt; Could not resolve all files for configuration &#x27;:common:desktopCompileClasspath&#x27;.
   &gt; Could not find org.jetbrains.compose.desktop:desktop-jvm-linux-x64:1.11.0-alpha02.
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

BUILD FAILED in 2m 25s
31 actionable tasks: 31 executed</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keyguard
