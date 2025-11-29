From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmake: 3.0.4 -> 3.0.5
Date: Sat, 29 Nov 2025 00:04:22 +0000
Message-ID: <466099.c3590721673@nixpkgs.nixlore.dev>
In-Reply-To: <466099@nixpkgs.nixlore.dev>
References: <466099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466099#issuecomment-3590721673
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466099`
Commit: [`d337bad984a0bf38a72ccc515572f8643b2a867b`](https://github.com/NixOS/nixpkgs/commit/d337bad984a0bf38a72ccc515572f8643b2a867b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d337bad984a0bf38a72ccc515572f8643b2a867b..pull/466099/head))
Merge: [`d5b70deac6913913158cf63e4d0d4f6f1f9f8121`](https://github.com/NixOS/nixpkgs/commit/d5b70deac6913913158cf63e4d0d4f6f1f9f8121)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/19776001460

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xmake

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xmake

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xmake

---

Error logs: `x86_64-darwin`

xmake
<pre>checking for toolchain ... envs
checking for readline .. no
checking for curses .. no
checking for atomic .. no
checking for lua .. no
checking for luajit .. no
checking for lz4 .. no
checking for sv .. no
checking for tbox .. no
checking for wchar .. no
analyzing project configuration ..
generating build/macosx/x86_64/release/xmake.config.h ..
build/macosx/x86_64/release/xmake.config.h is generated!
generating makefile ..
makefile is generated!
configurePhase completed in 2 minutes 13 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/lbkni2ik42yc5hic017z8r6h5gn1gy04-bash-5.3p3/bin/bash
Makefile:30: *** missing separator.  Stop.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xmake

---

Error logs: `aarch64-darwin`

xmake
<pre>checking for the shared library linker (sh) ... clang++
checking for toolchain ... envs
checking for readline .. no
checking for curses .. no
checking for atomic .. no
checking for lua .. no
checking for luajit .. no
checking for lz4 .. no
checking for sv .. no
checking for tbox .. no
checking for wchar .. no
analyzing project configuration ..
generating build/macosx/arm64/release/xmake.config.h ..
build/macosx/arm64/release/xmake.config.h is generated!
generating makefile ..
makefile is generated!
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash
Makefile:30: *** missing separator.  Stop.</pre>
