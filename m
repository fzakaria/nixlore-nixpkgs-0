From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: 2.4.3 -> 2.4.4
Date: Tue, 12 May 2026 18:43:58 +0000
Message-ID: <519492.c4433666855@nixpkgs.nixlore.dev>
In-Reply-To: <519492@nixpkgs.nixlore.dev>
References: <519492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519492#issuecomment-4433666855
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519492`
Commit: [`a12530317ab93135f25e225a34ca2409b8255eb3`](https://github.com/NixOS/nixpkgs/commit/a12530317ab93135f25e225a34ca2409b8255eb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a12530317ab93135f25e225a34ca2409b8255eb3..pull/519492/head))
Merge: [`c209d71850fa8dbf923c5c7f02e6920048e757f6`](https://github.com/NixOS/nixpkgs/commit/c209d71850fa8dbf923c5c7f02e6920048e757f6)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25754129022

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dovecot (dovecot_2_4)
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dovecot (dovecot_2_4)
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- dovecot (dovecot_2_4)
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)

---

Error logs: `x86_64-darwin`

dovecot
<pre>  CC       ostream-openssl.lo
  CC       iostream-ssl.lo
  CC       iostream-ssl-context-cache.lo
  CC       iostream-ssl-test.lo
  CC       ssl-settings.lo
  CCLD     libssl_iostream_openssl.la
  CCLD     libssl_iostream.la
  CCLD     test-iostream-ssl

libtool: warning: Linking the executable test-iostream-ssl against the loadable module
libtool: warning: libssl_iostream_openssl.so is not portable!
ld: can&#x27;t link with bundle (MH_BUNDLE) only dylibs (MH_DYLIB) file &#x27;./.libs/libssl_iostream_openssl.so&#x27; for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:871: test-iostream-ssl] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-10390-1894353356/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:618: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-10390-1894353356/source/src&#x27;
make[1]: *** [Makefile:750: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-10390-1894353356/source&#x27;
make: *** [Makefile:592: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- dovecot (dovecot_2_4)
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)

---

Error logs: `aarch64-darwin`

dovecot
<pre>  CC       ostream-openssl.lo
  CC       iostream-ssl.lo
  CC       iostream-ssl-context-cache.lo
  CC       iostream-ssl-test.lo
  CC       ssl-settings.lo
  CCLD     libssl_iostream_openssl.la
  CCLD     libssl_iostream.la
  CCLD     test-iostream-ssl

libtool: warning: Linking the executable test-iostream-ssl against the loadable module
libtool: warning: libssl_iostream_openssl.so is not portable!
ld: can&#x27;t link with bundle (MH_BUNDLE) only dylibs (MH_DYLIB) file &#x27;./.libs/libssl_iostream_openssl.so&#x27; for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:871: test-iostream-ssl] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-4935-1759737659/source/src/lib-ssl-iostream&#x27;
make[2]: *** [Makefile:618: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-4935-1759737659/source/src&#x27;
make[1]: *** [Makefile:750: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4935-1759737659/source&#x27;
make: *** [Makefile:592: all] Error 2</pre>
