From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swi-prolog: 9.2.9 -> 10.0.2
Date: Thu, 26 Feb 2026 20:49:03 +0000
Message-ID: <484079.c3969151893@nixpkgs.nixlore.dev>
In-Reply-To: <484079@nixpkgs.nixlore.dev>
References: <484079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484079#issuecomment-3969151893
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484079`
Commit: [`bbdd083ce3fe9421e520f3601618a920c968db36`](https://github.com/NixOS/nixpkgs/commit/bbdd083ce3fe9421e520f3601618a920c968db36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbdd083ce3fe9421e520f3601618a920c968db36..pull/484079/head))
Merge: [`de4aab481460814fcb490ff4729d0dcf0a94195a`](https://github.com/NixOS/nixpkgs/commit/de4aab481460814fcb490ff4729d0dcf0a94195a)

Logs: https://github.com/marcin-serwin/nixpkgs-review-gha/actions/runs/22458724510

---
### `x86_64-linux`

  :x: 1 package failed to build:

- terminusdb

  :white_check_mark: 5 packages built:

- ape
- apeClex
- pakcs
- swi-prolog
- swi-prolog-gui

---

Error logs: `x86_64-linux`

terminusdb
<pre>  checking ABI=64
  checking compiler gcc -O2 -pedantic -fomit-frame-pointer -m64 ... no, long long reliability test 1
  checking ABI=x32
  checking compiler gcc -O2 -pedantic -fomit-frame-pointer -mx32 ... no
  checking ABI=32
  checking compiler gcc -m32 -O2 -pedantic -fomit-frame-pointer ... no
  checking compiler gcc -O2 -pedantic -fomit-frame-pointer ... no, long long reliability test 1

  --- stderr
  configure: error: could not find a working compiler, see config.log for details

  thread &#x27;main&#x27; (2603) panicked at /build/cargo-deps-vendor/gmp-mpfr-sys-1.5.3/build.rs:1198:13:
  Program failed with code 1: cd &quot;/build/source/src/rust/target/release/build/gmp-mpfr-sys-fb4cfbdefc197e5d/out/build/gmp-build&quot; &amp;&amp; &quot;sh&quot; &quot;-c&quot; &quot;../gmp-src/configure --enable-fat --disable-shared --with-pic&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make[2]: *** [distribution/Makefile.rust:56: src/rust/target/release/libterminusdb_dylib.so] Error 101
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [distribution/Makefile.prolog:100: src/rust/librust.so] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:14: default] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- terminusdb

  :white_check_mark: 5 packages built:

- ape
- apeClex
- pakcs
- swi-prolog
- swi-prolog-gui

---

Error logs: `aarch64-linux`

terminusdb
<pre>  checking whether make sets $(MAKE)... yes
  checking whether make supports nested variables... yes
  checking whether to enable maintainer-specific portions of Makefiles... no
  checking ABI=64
  checking compiler gcc -O2 -pedantic ... no, long long reliability test 1
  checking ABI=32
  checking compiler gcc -O2 -pedantic -fomit-frame-pointer ... no, long long reliability test 1

  --- stderr
  configure: error: could not find a working compiler, see config.log for details

  thread &#x27;main&#x27; (2574) panicked at /build/cargo-deps-vendor/gmp-mpfr-sys-1.5.3/build.rs:1198:13:
  Program failed with code 1: cd &quot;/build/source/src/rust/target/release/build/gmp-mpfr-sys-da2909e63aa03a18/out/build/gmp-build&quot; &amp;&amp; &quot;sh&quot; &quot;-c&quot; &quot;../gmp-src/configure --enable-fat --disable-shared --with-pic&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make[2]: *** [distribution/Makefile.rust:56: src/rust/target/release/libterminusdb_dylib.so] Error 101
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [distribution/Makefile.prolog:100: src/rust/librust.so] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:14: default] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- terminusdb

  :white_check_mark: 3 packages built:

- ape
- apeClex
- swi-prolog

---

Error logs: `x86_64-darwin`

terminusdb
<pre>  cxx                : 0
  ===============================================================================
  running: cd &quot;/nix/build/nix-4738-2533844012/source/src/rust/target/release/build/tikv-jemalloc-sys-461597b39a9cd174/out/build&quot; &amp;&amp; MAKEFLAGS=&quot; -- SHELL=/nix/store/ymlpj1ajg53a2rblavf8zbaiwwaliv84-bash-5.3p9/bin/bash -j --jobserver-fds=5,6 --jobserver-auth=5,6&quot; &quot;make&quot;
  make[3]: Entering directory &#x27;/nix/build/nix-4738-2533844012/source/src/rust/target/release/build/tikv-jemalloc-sys-461597b39a9cd174/out/build&#x27;
  make[3]: Leaving directory &#x27;/nix/build/nix-4738-2533844012/source/src/rust/target/release/build/tikv-jemalloc-sys-461597b39a9cd174/out/build&#x27;

  --- stderr
  rm: cannot remove &#x27;conftest.dSYM&#x27;: Is a directory
  rm: cannot remove &#x27;conftest.dSYM&#x27;: Is a directory
  make[3]: *** No rule to make target &#x27;-j&#x27;.  Stop.

  thread &#x27;main&#x27; (443002) panicked at /nix/build/nix-4738-2533844012/cargo-deps-vendor/tikv-jemalloc-sys-0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7/build.rs:411:9:
  command did not execute successfully: cd &quot;/nix/build/nix-4738-2533844012/source/src/rust/target/release/build/tikv-jemalloc-sys-461597b39a9cd174/out/build&quot; &amp;&amp; MAKEFLAGS=&quot; -- SHELL=/nix/store/ymlpj1ajg53a2rblavf8zbaiwwaliv84-bash-5.3p9/bin/bash -j --jobserver-fds=5,6 --jobserver-auth=5,6&quot; &quot;make&quot;
  expected success, got: exit status: 2
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
make[2]: *** [distribution/Makefile.rust:56: src/rust/target/release/libterminusdb_dylib.dylib] Error 101
make[2]: Leaving directory &#x27;/nix/build/nix-4738-2533844012/source&#x27;
make[1]: *** [distribution/Makefile.prolog:100: src/rust/librust.dylib] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-4738-2533844012/source&#x27;
make: *** [Makefile:14: default] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- terminusdb

  :white_check_mark: 3 packages built:

- ape
- apeClex
- swi-prolog

---

Error logs: `aarch64-darwin`

terminusdb
<pre>  checking for sysctlbyname... yes
  checking for times... yes
  checking for library containing clock_gettime... none required
  checking for vsnprintf... yes
  checking whether vsnprintf works... yes
  checking whether sscanf needs writable input... no
  checking for struct pst_processor.psp_iticksperclktick... no
  checking for suitable m4...
  --- stderr
  configure: error: No usable m4 in $PATH or /usr/5bin (see config.log for reasons).

  thread &#x27;main&#x27; (278331) panicked at /nix/build/nix-4987-1387346459/cargo-deps-vendor/gmp-mpfr-sys-1.5.3/build.rs:1198:13:
  Program failed with code 1: cd &quot;/nix/build/nix-4987-1387346459/source/src/rust/target/release/build/gmp-mpfr-sys-ed3e8c0a95deeb85/out/build/gmp-build&quot; &amp;&amp; &quot;sh&quot; &quot;-c&quot; &quot;../gmp-src/configure --enable-fat --disable-shared --with-pic&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make[2]: *** [distribution/Makefile.rust:56: src/rust/target/release/libterminusdb_dylib.dylib] Error 101
make[2]: Leaving directory &#x27;/nix/build/nix-4987-1387346459/source&#x27;
make[1]: *** [distribution/Makefile.prolog:100: src/rust/librust.dylib] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-4987-1387346459/source&#x27;
make: *** [Makefile:14: default] Error 2</pre>
