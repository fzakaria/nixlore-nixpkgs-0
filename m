From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeufin: update deps
Date: Wed, 16 Jul 2025 14:29:58 +0000
Message-ID: <425714.c3078867121@nixpkgs.nixlore.dev>
In-Reply-To: <425714@nixpkgs.nixlore.dev>
References: <425714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425714#issuecomment-3078867121
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425714`
Commit: `ebd4b7c9ab413858bbf94c561b17d6587a2f0ddc`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- libeufin

---

Error logs: `aarch64-darwin`

libeufin
<pre>
* Where:
Build file '/nix/var/nix/builds/nix-build-libeufin-1.0.2.drv-45890-3657188779/libeufin/build.gradle' line: 4

* What went wrong:
Plugin [id: 'org.jetbrains.kotlin.jvm', version: '2.1.20'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.jetbrains.kotlin.jvm:org.jetbrains.kotlin.jvm.gradle.plugin:2.1.20')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 4s</pre>
