From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abe: init at 1.1
Date: Thu, 08 Jan 2026 00:51:58 +0000
Message-ID: <477913.c3721449836@nixpkgs.nixlore.dev>
In-Reply-To: <477913@nixpkgs.nixlore.dev>
References: <477913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477913#issuecomment-3721449836
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477913`
Commit: [`be1689deae1a7bc9ef922d5e3effe22e88647976`](https://github.com/NixOS/nixpkgs/commit/be1689deae1a7bc9ef922d5e3effe22e88647976) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be1689deae1a7bc9ef922d5e3effe22e88647976..pull/477913/head))
Merge: [`ed1dae7497511caeb8682d79a4cbcb21b3a438de`](https://github.com/NixOS/nixpkgs/commit/ed1dae7497511caeb8682d79a4cbcb21b3a438de)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/20801116210

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- abe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- abe

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- abe

---

Error logs: `x86_64-darwin`

abe
<pre>./configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/sh&quot;
configure flags: --prefix=/nix/store/gw3yfm260bir78ja35hbghz3y2bra4qq-abe-1.1
creating cache ./config.cache
checking for a BSD compatible install... /nix/store/i5j9js9ip06p0qjfrgrlv127bz4pdhy5-coreutils-9.8/bin/install -c
checking whether build environment is sane... yes
checking whether make sets ${MAKE}... yes
checking for working aclocal-1.4... missing
checking for working autoconf... missing
checking for working automake-1.4... missing
checking for working autoheader... missing
checking for working makeinfo... missing
checking host system type... i386-apple-darwin24.6.0
checking for gcc... clang
checking whether the C compiler (clang  ) works... yes
checking whether the C compiler (clang  ) is a cross-compiler... no
checking whether we are using GNU C... yes
checking whether clang accepts -g... yes
checking for c++... clang++
checking whether the C++ compiler (clang++  ) works... no
configure: error: installation or configuration problem: C++ compiler cannot create executables.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- abe

---

Error logs: `aarch64-darwin`

abe
<pre>./configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/sh&quot;
configure flags: --prefix=/nix/store/1vaqgbk5g2ik3gzc755m54lpddn1i02b-abe-1.1
creating cache ./config.cache
checking for a BSD compatible install... /nix/store/l60153ymb6kdnavlpaghi7h5fz7gh7iw-coreutils-9.8/bin/install -c
checking whether build environment is sane... yes
checking whether make sets ${MAKE}... yes
checking for working aclocal-1.4... missing
checking for working autoconf... missing
checking for working automake-1.4... missing
checking for working autoheader... missing
checking for working makeinfo... missing
checking host system type... aarch64-apple-darwin24.6.0
checking for gcc... clang
checking whether the C compiler (clang  ) works... yes
checking whether the C compiler (clang  ) is a cross-compiler... no
checking whether we are using GNU C... yes
checking whether clang accepts -g... yes
checking for c++... clang++
checking whether the C++ compiler (clang++  ) works... no
configure: error: installation or configuration problem: C++ compiler cannot create executables.</pre>
