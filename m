From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf: 2.14.3 -> 3.1.0
Date: Tue, 29 Sep 2026 13:17:50 +0000
Message-ID: <568090.c5891099721@nixpkgs.nixlore.dev>
In-Reply-To: <568090@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090#issuecomment-5891099721
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568090`
Commit: `ee81d664eb0cd92e7fdf3e6d50bdf07c3c0aa9a5`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 3 packages built:

- nixpkgs-manual
- stirling-pdf
- stirling-pdf-desktop

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 2 packages failed to build:

- stirling-pdf-desktop
- stirling-pdf

  ✅ 1 package built:

- nixpkgs-manual

---

stirling-pdf-desktop
<pre>Execution failed for task &#x27;:stirling-pdf:bootJar&#x27; (registered by plugin &#x27;org.springframework.boot&#x27;).
&gt; Could not resolve all files for configuration &#x27;:stirling-pdf:runtimeClasspath&#x27;.
   &gt; Could not find com.stirling:jpdfium-natives-linux-arm64:1.1.5.
     Required by:
         project &#x27;:stirling-pdf&#x27; &gt; project &#x27;:common&#x27;

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.7.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 3m 15s
16 actionable tasks: 15 executed, 1 up-to-date</pre>

stirling-pdf
<pre>Execution failed for task &#x27;:stirling-pdf:bootJar&#x27; (registered by plugin &#x27;org.springframework.boot&#x27;).
&gt; Could not resolve all files for configuration &#x27;:stirling-pdf:runtimeClasspath&#x27;.
   &gt; Could not find com.stirling:jpdfium-natives-linux-arm64:1.1.5.
     Required by:
         project &#x27;:stirling-pdf&#x27; &gt; project &#x27;:common&#x27;

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.7.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 4m 21s
19 actionable tasks: 18 executed, 1 up-to-date</pre>
