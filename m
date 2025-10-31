From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: 0.31.3 -> 0.31.4
Date: Fri, 31 Oct 2025 22:59:18 +0000
Message-ID: <454808.c3475138637@nixpkgs.nixlore.dev>
In-Reply-To: <454808@nixpkgs.nixlore.dev>
References: <454808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454808#issuecomment-3475138637
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454808`
Commit: [`2f9f2dbc34a5e2c958e93b9d947f3a7a543bde0d`](https://github.com/NixOS/nixpkgs/commit/2f9f2dbc34a5e2c958e93b9d947f3a7a543bde0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f9f2dbc34a5e2c958e93b9d947f3a7a543bde0d..pull/454808/head))
Merge: [`539335dbf6c3bb175fb983ef42b54d99aa978c72`](https://github.com/NixOS/nixpkgs/commit/539335dbf6c3bb175fb983ef42b54d99aa978c72)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18986986602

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
<pre>[ 94%] Building C object CMakeFiles/zlibstatic.dir/arch/x86/adler32_ssse3.c.o
[ 95%] Building C object CMakeFiles/zlibstatic.dir/arch/x86/crc32_fold_pclmulqdq.c.o
In file included from /nix/build/nix-8184-707134722/source/ext/zlib-ng/arch/x86/slide_hash_sse2.c:12:
In file included from /nix/build/nix-8184-707134722/source/ext/zlib-ng/arch/x86/../../deflate.h:13:
/nix/build/nix-8184-707134722/source/ext/zlib-ng/arch/x86/../../zutil.h:114:11: warning: &#x27;OS_CODE&#x27; macro redefined [-Wmacro-redefined]
  114 | #  define OS_CODE 19
      |           ^
/nix/build/nix-8184-707134722/source/ext/zlib-ng/arch/x86/../../zutil.h:102:11: note: previous definition is here
  102 | #  define OS_CODE  7
      |           ^
1 warning generated.
[ 96%] Building C object CMakeFiles/zlibstatic.dir/gzlib.c.o
[ 97%] Building C object CMakeFiles/zlibstatic.dir/gzread.c.o
[ 98%] Building C object CMakeFiles/zlibstatic.dir/gzwrite.c.o
[100%] Linking C static library libz.a
[100%] Built target zlibstatic
[ 90%] No install step for &#x27;zlib-ng&#x27;
[ 95%] Completed &#x27;zlib-ng&#x27;
[ 95%] Built target zlib-ng
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- splitcode
