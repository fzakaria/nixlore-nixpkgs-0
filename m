From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyguard: 2.3.3 -> 2.3.4
Date: Sun, 08 Feb 2026 12:35:41 +0000
Message-ID: <488310.c3867101385@nixpkgs.nixlore.dev>
In-Reply-To: <488310@nixpkgs.nixlore.dev>
References: <488310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488310#issuecomment-3867101385
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488310`
Commit: [`1c439820007bb4d64752297dce50eb1205a3e8e2`](https://github.com/NixOS/nixpkgs/commit/1c439820007bb4d64752297dce50eb1205a3e8e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c439820007bb4d64752297dce50eb1205a3e8e2..pull/488310/head))
Merge: [`4d318e54ad40c2491947c11892297c253ac76444`](https://github.com/NixOS/nixpkgs/commit/4d318e54ad40c2491947c11892297c253ac76444)

Logs: https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/21798017149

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
