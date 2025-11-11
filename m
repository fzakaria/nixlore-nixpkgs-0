From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.frida-python: 17.2.11 -> 17.5.1
Date: Tue, 11 Nov 2025 15:41:35 +0000
Message-ID: <456756.c3517515254@nixpkgs.nixlore.dev>
In-Reply-To: <456756@nixpkgs.nixlore.dev>
References: <456756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456756#issuecomment-3517515254
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456756`
Commit: `7ab6b0f14e507c008f91a758b38d0650e0012684`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

  :white_check_mark: 19 packages built:

- androguard (python313Packages.androguard)
- androguard.dist (python313Packages.androguard.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- frida-tools
- frida-tools.dist
- jnitrace
- jnitrace.dist
- python312Packages.androguard
- python312Packages.androguard.dist
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist

---

Error logs: `aarch64-darwin`

jadx
<pre>
* Where:
Build file &#x27;/nix/var/nix/builds/nix-build-jadx-1.5.0.drv-0/b/source/buildSrc/build.gradle.kts&#x27; line: 1

* What went wrong:
Plugin [id: &#x27;org.gradle.kotlin.kotlin-dsl&#x27;, version: &#x27;5.2.0&#x27;] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:5.2.0&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 12s</pre>
