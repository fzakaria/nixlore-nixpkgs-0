From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Wed, 03 Dec 2025 09:11:59 +0000
Message-ID: <462560.c3605816152@nixpkgs.nixlore.dev>
In-Reply-To: <462560@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#issuecomment-3605816152
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462560`
Commit: [`bec46faaf4fcb1ccc64ff6ed40fb1bc6eb21421f`](https://github.com/NixOS/nixpkgs/commit/bec46faaf4fcb1ccc64ff6ed40fb1bc6eb21421f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bec46faaf4fcb1ccc64ff6ed40fb1bc6eb21421f..pull/462560/head))
Merge: [`a64d1949d95ca919ecd55eef3b72106d60181c71`](https://github.com/NixOS/nixpkgs/commit/a64d1949d95ca919ecd55eef3b72106d60181c71)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19887710112

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- animeko

---
### `aarch64-linux`

  :x: 1 package failed to build:

- animeko

---

Error logs: `aarch64-linux`

animeko
<pre>Build file &#x27;/build/source/torrent/anitorrent/build.gradle.kts&#x27; line: 65

* What went wrong:
Unsupported architecture: AARCH64

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 2m 23s
9 actionable tasks: 9 executed
Configuration cache entry stored.</pre>
