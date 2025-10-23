From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: 0.31.3 -> 0.31.4
Date: Thu, 23 Oct 2025 08:53:47 +0000
Message-ID: <454808.c3435813755@nixpkgs.nixlore.dev>
In-Reply-To: <454808@nixpkgs.nixlore.dev>
References: <454808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454808#issuecomment-3435813755
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454808`
Commit: [`266856b7e02f9b58a25705276c1463c5ca38c7c4`](https://github.com/NixOS/nixpkgs/commit/266856b7e02f9b58a25705276c1463c5ca38c7c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/266856b7e02f9b58a25705276c1463c5ca38c7c4..pull/454808/head))
Merge: [`bd8d83a269b4c5ec82046262f53b8a8f7b58878e`](https://github.com/NixOS/nixpkgs/commit/bd8d83a269b4c5ec82046262f53b8a8f7b58878e)

Logs: https://github.com/nartsisss/nixpkgs-review-gha/actions/runs/18742702071

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- splitcode

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- splitcode

---

Error logs: `x86_64-darwin`

splitcode
<pre>  114 | #  define OS_CODE 19
      |           ^
/nix/build/nix-11123-3606565695/source/ext/zlib-ng/arch/x86/../../zutil.h:102:11: note: previous definition is here
  102 | #  define OS_CODE  7
      |           ^
clang: warning: argument unused during compilation: &#x27;-fno-semantic-interposition&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-fno-semantic-interposition&#x27; [-Wunused-command-line-argument]
1 warning generated.
[ 96%] Building C object CMakeFiles/zlib.dir/gzlib.c.o
[ 97%] Building C object CMakeFiles/zlib.dir/gzread.c.o
[ 98%] Building C object CMakeFiles/zlib.dir/gzwrite.c.o
clang: warning: argument unused during compilation: &#x27;-fno-semantic-interposition&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-fno-semantic-interposition&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-fno-semantic-interposition&#x27; [-Wunused-command-line-argument]
[100%] Linking C shared library libz.dylib
[100%] Built target zlib
[ 90%] No install step for &#x27;zlib-ng&#x27;
[ 95%] Completed &#x27;zlib-ng&#x27;
[ 95%] Built target zlib-ng
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- splitcode
