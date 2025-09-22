From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 1.2.0 -> 1.3.2
Date: Mon, 22 Sep 2025 08:55:35 +0000
Message-ID: <445032.c3317664481@nixpkgs.nixlore.dev>
In-Reply-To: <445032@nixpkgs.nixlore.dev>
References: <445032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445032#issuecomment-3317664481
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445032`
Commit: `2c960a66d9cc3f2831b24c1e37a0be778ae8acaa`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- stirling-pdf

---

Error logs: `aarch64-darwin`

stirling-pdf
<pre>
[Incubating] Problems report is available at: file:///private/tmp/nix-build-stirling-pdf-1.3.2.drv-0/source/build/reports/problems/problems-report.html

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task &#x27;:common:test&#x27;.
&gt; There were failing tests. See the report at: file:///private/tmp/nix-build-stirling-pdf-1.3.2.drv-0/source/app/common/build/reports/tests/test/index.html

* Try:
&gt; Run with --scan to get full insights.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 47s
19 actionable tasks: 10 executed, 9 up-to-date</pre>
