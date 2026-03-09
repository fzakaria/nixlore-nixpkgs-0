From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] jadx: 1.5.0 -> 1.5.3
Date: Mon, 09 Mar 2026 00:05:04 +0000
Message-ID: <495299.c4020315132@nixpkgs.nixlore.dev>
In-Reply-To: <495299@nixpkgs.nixlore.dev>
References: <495299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495299#issuecomment-4020315132
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495299`
Commit: `9a03d2a1acabee5e4384e5e637a954f43865b1b5`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

---

Error logs: `aarch64-darwin`

jadx
<pre>
* Where:
Settings file &#x27;/nix/var/nix/builds/nix-82077-1616243669/source/settings.gradle.kts&#x27; line: 1

* What went wrong:
Plugin [id: &#x27;org.gradle.toolchains.foojay-resolver-convention&#x27;, version: &#x27;0.8.0&#x27;] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.toolchains.foojay-resolver-convention:org.gradle.toolchains.foojay-resolver-convention.gradle.plugin:0.8.0&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 27s</pre>
