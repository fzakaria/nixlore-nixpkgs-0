From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ab-download-manager: init at 1.8.7
Date: Sat, 04 Jul 2026 12:35:23 +0000
Message-ID: <510871.c4882013025@nixpkgs.nixlore.dev>
In-Reply-To: <510871@nixpkgs.nixlore.dev>
References: <510871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510871#issuecomment-4882013025
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510871`
Commit: `553a39c252de9dc10cb984cbebede66d7e8cbabd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ab-download-manager

---

ab-download-manager
<pre>
* Where:
Build file &#x27;/build/source/compositeBuilds/shared/build.gradle.kts&#x27; line: 1

* What went wrong:
Plugin [id: &#x27;org.jetbrains.kotlin.jvm&#x27;, version: &#x27;2.3.20&#x27;, apply: false] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (None of the included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.jetbrains.kotlin.jvm:org.jetbrains.kotlin.jvm.gradle.plugin:2.3.20&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 10s</pre>
