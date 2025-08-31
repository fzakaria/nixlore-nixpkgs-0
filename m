From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyguard: 1.13.0 -> 1.14.1
Date: Sun, 31 Aug 2025 07:40:24 +0000
Message-ID: <438826.c3239863547@nixpkgs.nixlore.dev>
In-Reply-To: <438826@nixpkgs.nixlore.dev>
References: <438826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438826#issuecomment-3239863547
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438826`
Commit: [`af17a5f0f2d9d1cc0b8b60097b16779feb6ea3fe`](https://github.com/NixOS/nixpkgs/commit/af17a5f0f2d9d1cc0b8b60097b16779feb6ea3fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af17a5f0f2d9d1cc0b8b60097b16779feb6ea3fe..pull/438826/head))
Merge: [`05d5442ed79919040178e57fad610f3539cfbc79`](https://github.com/NixOS/nixpkgs/commit/05d5442ed79919040178e57fad610f3539cfbc79)

Logs: https://github.com/brianmcgillion/nixpkgs-review-gha/actions/runs/17354133567

---
### `x86_64-linux`

  :x: 1 package failed to build:

- keyguard

---

Error logs: `x86_64-linux`

keyguard
<pre>- Plugin Repositories (could not resolve plugin artifact &#x27;com.android.application:com.android.application.gradle.plugin:8.12.1&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository
    Google
    MavenRepo

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 57s
3 actionable tasks: 3 executed</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- keyguard

---

Error logs: `aarch64-linux`

keyguard
<pre>- Plugin Repositories (could not resolve plugin artifact &#x27;com.android.application:com.android.application.gradle.plugin:8.12.1&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository
    Google
    MavenRepo

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 44s
3 actionable tasks: 3 executed</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
