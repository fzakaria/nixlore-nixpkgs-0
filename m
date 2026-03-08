From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzip: 0.651 -> 0.660
Date: Sun, 08 Mar 2026 07:35:18 +0000
Message-ID: <494823.c4018568519@nixpkgs.nixlore.dev>
In-Reply-To: <494823@nixpkgs.nixlore.dev>
References: <494823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494823#issuecomment-4018568519
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494823`
Commit: [`8d8c48a7b72e9150795d56def9fa48bf95bb1f9d`](https://github.com/NixOS/nixpkgs/commit/8d8c48a7b72e9150795d56def9fa48bf95bb1f9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d8c48a7b72e9150795d56def9fa48bf95bb1f9d..pull/494823/head))
Merge: [`3b5f29ca3d79d71950d6f1d339f11ae606bb7693`](https://github.com/NixOS/nixpkgs/commit/3b5f29ca3d79d71950d6f1d339f11ae606bb7693)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/22816459197

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- lrzip

---

Error logs: `x86_64-darwin`

lrzip
<pre>  555 |                 print_stuff(__VA_ARGS__); \
      |                             ^~~~~~~~~~~
./lrzip_private.h:535:23: note: expanded from macro &#x27;print_stuff&#x27;
  535 |         print_stuff(control, __VA_ARGS__); \
      |                              ^~~~~~~~~~~
4 warnings generated.
  CC       util.lo
  CC       md5.lo
  CC       aes.lo
  CC       sha4.lo
  CXX      libzpaq/libzpaq.lo
  CXXLD    libtmplrzip.la
  CXXLD    lrzip
ld: in ./.libs/libtmplrzip.a(7zCrcOpt_asm.o), archive member &#x27;7zCrcOpt_asm.o&#x27; with length 2880 is not mach-o or llvm bitcode file &#x27;./.libs/libtmplrzip.a&#x27; for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:640: lrzip] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-4960-2108362677/source&#x27;
make[1]: *** [Makefile:813: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4960-2108362677/source&#x27;
make: *** [Makefile:521: all] Error 2</pre>
