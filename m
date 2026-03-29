From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: fix `installCheckPhase` on Darwin
Date: Sun, 29 Mar 2026 13:00:02 +0000
Message-ID: <504519.c4150115850@nixpkgs.nixlore.dev>
In-Reply-To: <504519@nixpkgs.nixlore.dev>
References: <504519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504519#issuecomment-4150115850
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504519`
Commit: `93da9175c073abf5ce2f84e2b9cc52be3dff5e10`

---
### `x86_64-darwin`

  :x: 40 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_95.lix)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_95.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_95.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_95.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_95.lix.man)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_95.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_95.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_95.nixpkgs-reviewFull.dist)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_95.nurl)

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-serve-ng.doc
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng)
- lixPackageSets.latest.nix-serve-ng.doc (lixPackageSets.lix_2_95.nix-serve-ng.doc)

  :white_check_mark: 38 packages built:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_95.lix)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_95.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_95.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_95.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_95.lix.man)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_95.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_95.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_95.nixpkgs-reviewFull.dist)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_95.nurl)

---

Error logs: `x86_64-darwin`

lixPackageSets.git.lix
<pre>[79/79] 🌒 installcheck - lix:functional2                                                       290/300s   614 subtests passed
[79/79] 🌓 installcheck - lix:functional2                                                       291/300s   617 subtests passed
[79/79] 🌔 installcheck - lix:functional2                                                       292/300s   619 subtests passed
[79/79] 🌕 installcheck - lix:functional2                                                       293/300s   622 subtests passed
[79/79] 🌖 installcheck - lix:functional2                                                       294/300s   626 subtests passed
[79/79] 🌗 installcheck - lix:functional2                                                       295/300s   629 subtests passed
[79/79] 🌘 installcheck - lix:functional2                                                       296/300s   632 subtests passed
[79/79] 🌑 installcheck - lix:functional2                                                       297/300s   634 subtests passed
[79/79] 🌒 installcheck - lix:functional2                                                       298/300s   638 subtests passed
[79/79] 🌓 installcheck - lix:functional2                                                       299/300s   640 subtests passed
79/79 installcheck - lix:functional2                                             TIMEOUT        300.16s   killed by signal 15 SIGTERM
&gt;&gt;&gt; BUILD_TEST_ENV=/nix/store/dxgc0ff747kxyvs4k6fcsc2is9jc4nwa-file_cmds-457.140.3/bin:/nix/store/5h1pywgsc400gcsnf52n8y70q6gvbd9w-shell_cmds-326/bin:/nix/store/dbqsj2ap52ihf7gf6m5wd7djrmr472rj-text_cmds-195/bin MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=68 MESON_TEST_ITERATION=1 NIX_BIN_DIR=/nix/store/vkyswgmyidkbj0v6x1gics9sk7a284b1-lix-2.96.0-pre-20260317_96db7c79cf2a/bin DYLD_LIBRARY_PATH=/nix/var/nix/b/6wzlid9m8yvy9bkid9122yr6fn/source/build/lix ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 system=x86_64-darwin LD_LIBRARY_PATH=/nix/var/nix/b/6wzlid9m8yvy9bkid9122yr6fn/source/build/lix BUILD_TEST_SHELL=/nix/store/hzc40jxl7zhc1cikxri178a4w6f4fzd6-bash-interactive-5.3p9/bin UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash /nix/var/nix/b/6wzlid9m8yvy9bkid9122yr6fn/source/build/../tests/functional2/meson-tap-wrap.sh /nix/store/pjh8489phfdjjmj9j0lxmv4yxqr190fg-python3-3.13.12-env/bin/python3 -m pytest --tap -n auto --maxprocesses=12 --dist=worksteal /nix/var/nix/b/6wzlid9m8yvy9bkid9122yr6fn/source/tests/functional2

Ok:                66
Fail:              0
Skipped:           8
Timeout:           5

Full log written to /nix/var/nix/b/6wzlid9m8yvy9bkid9122yr6fn/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.latest.lix
<pre>[80/80] 🌖 installcheck - lix:functional2                                                       290/300s   586 subtests passed
[80/80] 🌗 installcheck - lix:functional2                                                       291/300s   589 subtests passed
[80/80] 🌘 installcheck - lix:functional2                                                       292/300s   593 subtests passed
[80/80] 🌑 installcheck - lix:functional2                                                       293/300s   595 subtests passed
[80/80] 🌒 installcheck - lix:functional2                                                       294/300s   600 subtests passed
[80/80] 🌓 installcheck - lix:functional2                                                       295/300s   601 subtests passed
[80/80] 🌔 installcheck - lix:functional2                                                       296/300s   604 subtests passed
[80/80] 🌕 installcheck - lix:functional2                                                       297/300s   609 subtests passed
[80/80] 🌖 installcheck - lix:functional2                                                       298/300s   615 subtests passed
[80/80] 🌗 installcheck - lix:functional2                                                       299/300s   616 subtests passed
80/80 installcheck - lix:functional2                                             TIMEOUT        300.15s   killed by signal 15 SIGTERM
&gt;&gt;&gt; BUILD_TEST_ENV=/nix/store/dxgc0ff747kxyvs4k6fcsc2is9jc4nwa-file_cmds-457.140.3/bin:/nix/store/5h1pywgsc400gcsnf52n8y70q6gvbd9w-shell_cmds-326/bin:/nix/store/dbqsj2ap52ihf7gf6m5wd7djrmr472rj-text_cmds-195/bin DYLD_LIBRARY_PATH=/nix/var/nix/b/2x4gh9a9dvjk27025acnc9q7zc/source/build/lix MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/nix/var/nix/b/2x4gh9a9dvjk27025acnc9q7zc/source/build/lix MALLOC_PERTURB_=47 MESON_TEST_ITERATION=1 NIX_BIN_DIR=/nix/store/3cl7jzic5hzkc74vg2kx6hf89jzh4vpr-lix-2.95.1/bin ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 system=x86_64-darwin BUILD_TEST_SHELL=/nix/store/hzc40jxl7zhc1cikxri178a4w6f4fzd6-bash-interactive-5.3p9/bin UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash /nix/var/nix/b/2x4gh9a9dvjk27025acnc9q7zc/source/build/../tests/functional2/meson-tap-wrap.sh /nix/store/pjh8489phfdjjmj9j0lxmv4yxqr190fg-python3-3.13.12-env/bin/python3 -m pytest --tap -n auto --maxprocesses=12 --dist=worksteal /nix/var/nix/b/2x4gh9a9dvjk27025acnc9q7zc/source/tests/functional2

Ok:                67
Fail:              0
Skipped:           8
Timeout:           5

Full log written to /nix/var/nix/b/2x4gh9a9dvjk27025acnc9q7zc/source/build/meson-logs/testlog.txt</pre>

---

Error logs: `aarch64-darwin`

lixPackageSets.git.nix-serve-ng
<pre>[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/b/64iihy8gfhzzd87l9s7gdlpb5m/tmp.NVq4rX7Yel/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/0n61piznjrlximmyls51nq9ynkakn76j-nix-serve-ng-1.1.0-unstable-2026-03-26 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/h77apw2l1ffnjrhr6by2bp81x9zxmgv3-nix-serve-ng-1.1.0-unstable-2026-03-26-doc/share/doc/nix-serve-ng-1.1.0-unstable-2026-03-26 --with-gcc=clang --package-db=/nix/var/nix/b/64iihy8gfhzzd87l9s7gdlpb5m/tmp.NVq4rX7Yel/package.conf.d --ghc-option=-j14 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping -flix --extra-lib-dirs=/nix/store/bhgshgf39gcyxrr75mhn1158317w824d-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qvvfglczwvxbhrx6ssmq1y6qgr8ld0f9-libffi-40/lib --extra-lib-dirs=/nix/store/rmyjb5cx218173jq39mfqs2akba65qq4-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/a85h00app701vf0ggln0r97yayszvwkk-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/pnazzar06qzgcbsln5shjnmrq0krryww-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/hnb6cg3cfrsnhfppiaa6zzpk1i57wzm3-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/7svw39xl7xpp5mz0w4ji1dlfli3kf4rb-boost-1.89.0-dev/include --extra-lib-dirs=/nix/store/7svw39xl7xpp5mz0w4ji1dlfli3kf4rb-boost-1.89.0-dev/lib --extra-lib-dirs=/nix/store/4jlf65fhhfkb6mnrlcbmnrbk4c0szjxp-boost-1.89.0/lib --extra-include-dirs=/nix/store/b8bh4mjg8lbm6d3da780ai5q6i36vddh-lix-2.96.0-pre-20260317_96db7c79cf2a-dev/include --extra-lib-dirs=/nix/store/b8bh4mjg8lbm6d3da780ai5q6i36vddh-lix-2.96.0-pre-20260317_96db7c79cf2a-dev/lib --extra-include-dirs=/nix/store/8mjm6c4bj82z34s6jiglwpsy0sy5bkyq-boehm-gc-8.2.12-dev/include --extra-lib-dirs=/nix/store/8mjm6c4bj82z34s6jiglwpsy0sy5bkyq-boehm-gc-8.2.12-dev/lib --extra-lib-dirs=/nix/store/2zksq7q8z3wy2dyja5lkadyip95hp11d-boehm-gc-8.2.12/lib --extra-include-dirs=/nix/store/f3ncli0pfw1crwiwzl5ayvbvzy8nlgjx-nlohmann_json-3.12.0/include --extra-lib-dirs=/nix/store/c52qb6l20gxcq7627mgzsyhzpax9wg21-lix-2.96.0-pre-20260317_96db7c79cf2a/lib --extra-include-dirs=/nix/store/0c61x3k92vpri6paimkhaf845ndy6xc2-zlib-1.3.2-dev/include --extra-lib-dirs=/nix/store/7c0c2fbdxhn649hhd3y70rq3804s7jri-zlib-1.3.2/lib --extra-include-dirs=/nix/store/i4pvg0v0aq6zbxjyjrn4qcj9pk0jd09d-bzip2-1.0.8-dev/include --extra-lib-dirs=/nix/store/i4pvg0v0aq6zbxjyjrn4qcj9pk0jd09d-bzip2-1.0.8-dev/lib --extra-lib-dirs=/nix/store/j6qr4h27v25sk9idgwz7kiwx0k4jp3cl-bzip2-1.0.8/lib --extra-include-dirs=/nix/store/4l8729yjln4zhnry763pklqb75dwmrd2-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/a85h00app701vf0ggln0r97yayszvwkk-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/i0hhsvlafn0zx3yl8yfcs714ps5qic00-zstd-1.5.7-dev/include --extra-lib-dirs=/nix/store/i0hhsvlafn0zx3yl8yfcs714ps5qic00-zstd-1.5.7-dev/lib --extra-lib-dirs=/nix/store/xq7dsd7b6x66fn1pqsif0pld0nw6rb33-zstd-1.5.7/lib --extra-include-dirs=/nix/store/zvsdwkgky235dc01akf4y7zd8gx758j4-xz-5.8.2-dev/include --extra-lib-dirs=/nix/store/zvsdwkgky235dc01akf4y7zd8gx758j4-xz-5.8.2-dev/lib --extra-lib-dirs=/nix/store/5q66lvzbahqbxl93zhj4qm44zxy3wr8y-xz-5.8.2/lib --extra-include-dirs=/nix/store/n4s0xlcv0dvz7if7karnlzagchgmrlvx-icu4c-76.1-dev/include --extra-lib-dirs=/nix/store/n4s0xlcv0dvz7if7karnlzagchgmrlvx-icu4c-76.1-dev/lib --extra-lib-dirs=/nix/store/lr18gf971sji4df6yngmr7l530xrdbh9-icu4c-76.1/lib --extra-include-dirs=/nix/store/w0wkgl8z1q745w8dgq5jcmxxzkgzaq3g-brotli-1.2.0-dev/include --extra-lib-dirs=/nix/store/w0wkgl8z1q745w8dgq5jcmxxzkgzaq3g-brotli-1.2.0-dev/lib --extra-lib-dirs=/nix/store/jq438nkz84g5h7q91mfvkbs6ws84nr3d-brotli-1.2.0-lib/lib --extra-include-dirs=/nix/store/2xrq7swcyjrvsbp5wk4qivwbzrqxasxr-curl-8.18.0-dev/include --extra-lib-dirs=/nix/store/2xrq7swcyjrvsbp5wk4qivwbzrqxasxr-curl-8.18.0-dev/lib --extra-include-dirs=/nix/store/2rpl1m5nxpd4jkn95mxl4rlvisg32apj-krb5-1.22.1-dev/include --extra-lib-dirs=/nix/store/2rpl1m5nxpd4jkn95mxl4rlvisg32apj-krb5-1.22.1-dev/lib --extra-lib-dirs=/nix/store/69l3pkqm75s60vxik5gbdz69kv8wx45d-krb5-1.22.1-lib/lib --extra-include-dirs=/nix/store/0n8ymd22pj8j7m2zicaw7fky58rni1mn-nghttp2-1.67.1-dev/include --extra-lib-dirs=/nix/store/0n8ymd22pj8j7m2zicaw7fky58rni1mn-nghttp2-1.67.1-dev/lib --extra-lib-dirs=/nix/store/6539lmb9izq67awsa4vm3d6nz82y8l4a-nghttp2-1.67.1-lib/lib --extra-include-dirs=/nix/store/yb22mc0sxd192bjw7in8w1dhvlzb181s-nghttp3-1.14.0-dev/include --extra-lib-dirs=/nix/store/yb22mc0sxd192bjw7in8w1dhvlzb181s-nghttp3-1.14.0-dev/lib --extra-lib-dirs=/nix/store/iglr7k61h013qw9yyww0f978qk794d67-nghttp3-1.14.0/lib --extra-include-dirs=/nix/store/by2xi0g1fxanb0wlh9zlf69b6bzlcxzl-ngtcp2-1.19.0-dev/include --extra-lib-dirs=/nix/store/by2xi0g1fxanb0wlh9zlf69b6bzlcxzl-ngtcp2-1.19.0-dev/lib --extra-lib-dirs=/nix/store/c15krkm3fjnbxgxx87h2lfzy4anwr024-ngtcp2-1.19.0/lib --extra-include-dirs=/nix/store/hfc4ccbjbvyad3zwnrzyx9866ahj417k-libidn2-2.3.8-dev/include --extra-lib-dirs=/nix/store/hfc4ccbjbvyad3zwnrzyx9866ahj417k-libidn2-2.3.8-dev/lib --extra-lib-dirs=/nix/store/zpmr8qjjh8gkkhlldhfghzfl6ahppbva-libidn2-2.3.8/lib --extra-include-dirs=/nix/store/a1m09nkw4zpqcjhdggiddb333b4z1v0l-openssl-3.6.1-dev/include --extra-lib-dirs=/nix/store/a1m09nkw4zpqcjhdggiddb333b4z1v0l-openssl-3.6.1-dev/lib --extra-lib-dirs=/nix/store/r3p3sm0hljbrznasz9wzxmpgn3brzh5x-openssl-3.6.1/lib --extra-include-dirs=/nix/store/0lrb7s1bw6hsk6cxfj8w5bps5kn9byal-libpsl-0.21.5-dev/include --extra-lib-dirs=/nix/store/0lrb7s1bw6hsk6cxfj8w5bps5kn9byal-libpsl-0.21.5-dev/lib --extra-lib-dirs=/nix/store/ngrr1j1h19wak5d38qkdm84mxl7p0hc4-libpsl-0.21.5/lib --extra-include-dirs=/nix/store/agdyii3r2v4laq6p6s78cq2pvzy8qprr-libssh2-1.11.1-dev/include --extra-lib-dirs=/nix/store/agdyii3r2v4laq6p6s78cq2pvzy8qprr-libssh2-1.11.1-dev/lib --extra-lib-dirs=/nix/store/k28gxc9bckhmznfhvxklnx4agaazclgb-libssh2-1.11.1/lib --extra-lib-dirs=/nix/store/7bxrgix4f88r6xvidyl035vxdbn2rnyk-curl-8.18.0/lib --extra-include-dirs=/nix/store/qyy7lj24l4g8p07j2m1gvnq8yzibdjjq-capnproto-1.4.0/include --extra-lib-dirs=/nix/store/qyy7lj24l4g8p07j2m1gvnq8yzibdjjq-capnproto-1.4.0/lib --extra-include-dirs=/nix/store/g8zy6hkzny91fzszghr5j3aj1bgqvl2q-editline-1.17.1-unstable-2025-05-24-dev/include --extra-lib-dirs=/nix/store/g8zy6hkzny91fzszghr5j3aj1bgqvl2q-editline-1.17.1-unstable-2025-05-24-dev/lib --extra-include-dirs=/nix/store/27isw1415xpv8j8nphr5xpzvh92w1cka-ncurses-6.6-dev/include --extra-lib-dirs=/nix/store/27isw1415xpv8j8nphr5xpzvh92w1cka-ncurses-6.6-dev/lib --extra-lib-dirs=/nix/store/bhgshgf39gcyxrr75mhn1158317w824d-ncurses-6.6/lib --extra-lib-dirs=/nix/store/z8lp9133vq1n7zivvz8mmz7pny9fwldi-editline-1.17.1-unstable-2025-05-24/lib --extra-include-dirs=/nix/store/1kgr3m3cjkjccnpnrcgw2g0l8zx2vhqk-sqlite-3.51.2-dev/include --extra-lib-dirs=/nix/store/1kgr3m3cjkjccnpnrcgw2g0l8zx2vhqk-sqlite-3.51.2-dev/lib --extra-lib-dirs=/nix/store/w4g9wg8n4f85cialnsdwriwlkjdff9b5-sqlite-3.51.2/lib --extra-include-dirs=/nix/store/56ikhinhjvigwm1ml7pg60aj98r7cnjc-gtest-1.17.0-dev/include --extra-lib-dirs=/nix/store/56ikhinhjvigwm1ml7pg60aj98r7cnjc-gtest-1.17.0-dev/lib --extra-lib-dirs=/nix/store/rxsbk5qkk5qx6qpm009r4gkrwndvaw6g-gtest-1.17.0/lib --extra-include-dirs=/nix/store/30c0jnns7i7mwid3m0cxa4p23zak4hac-libarchive-3.8.4-dev/include --extra-lib-dirs=/nix/store/30c0jnns7i7mwid3m0cxa4p23zak4hac-libarchive-3.8.4-dev/lib --extra-lib-dirs=/nix/store/gjpnrpnp9jvhk1ig1m8ims4gpjpm1hl8-libarchive-3.8.4-lib/lib --extra-include-dirs=/nix/store/gl15k2vsr9r4hjaq1msl785a11zrm10m-lowdown-2.0.4-dev/include --extra-lib-dirs=/nix/store/gl15k2vsr9r4hjaq1msl785a11zrm10m-lowdown-2.0.4-dev/lib --extra-lib-dirs=/nix/store/hfpbcqxj9hww04n7ngpwf5qvcx8zn2lz-lowdown-2.0.4-lib/lib --extra-include-dirs=/nix/store/0h60wmcw1lkshxqsbpwggyz4vz2xgbxg-rapidcheck-0-unstable-2023-12-14-dev/include --extra-lib-dirs=/nix/store/0h60wmcw1lkshxqsbpwggyz4vz2xgbxg-rapidcheck-0-unstable-2023-12-14-dev/lib --extra-lib-dirs=/nix/store/0jvspvsib850pzg33vqc9mcaj2li2cmh-rapidcheck-0-unstable-2023-12-14/lib --extra-include-dirs=/nix/store/c8azlfkv46dj0rwm04nljcq47kiip5zs-toml11-4.4.0/include --extra-lib-dirs=/nix/store/c8azlfkv46dj0rwm04nljcq47kiip5zs-toml11-4.4.0/lib --extra-include-dirs=/nix/store/dh5g48h07a2zrwmzs8hc8icmvkp6ay4b-pegtl-3.2.8/include --extra-include-dirs=/nix/store/za09xpqrjskzc0j3cl9v9hnk8lm4yqyh-aws-sdk-cpp-1.11.647-dev/include --extra-lib-dirs=/nix/store/za09xpqrjskzc0j3cl9v9hnk8lm4yqyh-aws-sdk-cpp-1.11.647-dev/lib --extra-include-dirs=/nix/store/i8rhzlw08vwqrb7yfswzx8s1cj6k1qa7-aws-crt-cpp-0.34.3-dev/include --extra-lib-dirs=/nix/store/i8rhzlw08vwqrb7yfswzx8s1cj6k1qa7-aws-crt-cpp-0.34.3-dev/lib --extra-include-dirs=/nix/store/shf546hqx2lg93i4y8b7lb0gl5ln5qyv-aws-c-auth-0.9.1/include --extra-lib-dirs=/nix/store/shf546hqx2lg93i4y8b7lb0gl5ln5qyv-aws-c-auth-0.9.1/lib --extra-include-dirs=/nix/store/44nhy4l8x73c913sknyvlwq2qag1h3r0-aws-c-sdkutils-0.2.4/include --extra-lib-dirs=/nix/store/44nhy4l8x73c913sknyvlwq2qag1h3r0-aws-c-sdkutils-0.2.4/lib --extra-include-dirs=/nix/store/ixm1jw5nhqkb4vbv5hvb2261w0rc3z6d-aws-c-cal-0.9.2/include --extra-lib-dirs=/nix/store/ixm1jw5nhqkb4vbv5hvb2261w0rc3z6d-aws-c-cal-0.9.2/lib --extra-include-dirs=/nix/store/d4vvvmb028j50zvcbli5n3bq0y8kixgc-aws-c-common-0.12.4/include --extra-lib-dirs=/nix/store/d4vvvmb028j50zvcbli5n3bq0y8kixgc-aws-c-common-0.12.4/lib --extra-include-dirs=/nix/store/4c71wh1rb2n8cv8s3fdz860m0dnkmb6n-aws-c-compression-0.3.1/include --extra-lib-dirs=/nix/store/4c71wh1rb2n8cv8s3fdz860m0dnkmb6n-aws-c-compression-0.3.1/lib --extra-include-dirs=/nix/store/g6wkx7im5342nxq3i32j4j5ad7bbwksm-aws-c-event-stream-0.5.7/include --extra-lib-dirs=/nix/store/g6wkx7im5342nxq3i32j4j5ad7bbwksm-aws-c-event-stream-0.5.7/lib --extra-include-dirs=/nix/store/l0vh10xdl1cvww1xf8zp9aqdkgxhhj3i-aws-c-http-0.10.4/include --extra-lib-dirs=/nix/store/l0vh10xdl1cvww1xf8zp9aqdkgxhhj3i-aws-c-http-0.10.4/lib --extra-include-dirs=/nix/store/13dic1nrv43xy033czcgv2xclk7mssjp-aws-c-io-0.22.0/include --extra-lib-dirs=/nix/store/13dic1nrv43xy033czcgv2xclk7mssjp-aws-c-io-0.22.0/lib --extra-include-dirs=/nix/store/7xcna3ii8kzjv1qzzr59k3cpkdjq9s64-aws-c-mqtt-0.13.3/include --extra-lib-dirs=/nix/store/7xcna3ii8kzjv1qzzr59k3cpkdjq9s64-aws-c-mqtt-0.13.3/lib --extra-include-dirs=/nix/store/yfla3m1cnvglbz8y6vdl0ikwc5l4l6xn-aws-c-s3-0.8.7/include --extra-lib-dirs=/nix/store/yfla3m1cnvglbz8y6vdl0ikwc5l4l6xn-aws-c-s3-0.8.7/lib --extra-include-dirs=/nix/store/fpnm2gfa1bmpvb1nmh874bh5igxf571c-aws-checksums-0.2.7/include --extra-lib-dirs=/nix/store/fpnm2gfa1bmpvb1nmh874bh5igxf571c-aws-checksums-0.2.7/lib --extra-include-dirs=/nix/store/ij5abm5ck58y0zmf9lw6fbsrkkawdi8i-s2n-tls-1.6.4-dev/include --extra-lib-dirs=/nix/store/5vg3di84sj07vg0yp7fj4xqlr7pr78iq-s2n-tls-1.6.4/lib --extra-lib-dirs=/nix/store/bz7nfcdj2v8nrx39m4wn5z10f3s0cpi1-aws-crt-cpp-0.34.3/lib --extra-include-dirs=/nix/store/v8ch6ayhfmlgv17gxx336vxhq4ksk7fg-aws-sdk-cpp-1.11.647/include --extra-lib-dirs=/nix/store/v8ch6ayhfmlgv17gxx336vxhq4ksk7fg-aws-sdk-cpp-1.11.647/lib --extra-include-dirs=/nix/store/l3cry05mn6pnsk3k2jrzkiv517g900pp-atf-0.23/include --extra-lib-dirs=/nix/store/l3cry05mn6pnsk3k2jrzkiv517g900pp-atf-0.23/lib --extra-include-dirs=/nix/store/ldqlpynprmavm7x0j7qdpvndx5y0hpz0-bash-5.3p9-dev/include --extra-lib-dirs=/nix/store/ldqlpynprmavm7x0j7qdpvndx5y0hpz0-bash-5.3p9-dev/lib --extra-lib-dirs=/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/lib --extra-include-dirs=/nix/store/7gd2dll1v22qphn4xrfybz42cjgn03yx-lzo-2.10-dev/include --extra-lib-dirs=/nix/store/7gd2dll1v22qphn4xrfybz42cjgn03yx-lzo-2.10-dev/lib --extra-lib-dirs=/nix/store/v8jmkny40crpkhimdqjrdb0bs1ycvbbg-lzo-2.10/lib --extra-include-dirs=/nix/store/z67l0lim5plirgxwicfinhfaq9jsmzja-libxml2-2.15.1-dev/include --extra-lib-dirs=/nix/store/z67l0lim5plirgxwicfinhfaq9jsmzja-libxml2-2.15.1-dev/lib --extra-lib-dirs=/nix/store/2hrh2ci6j0kahh4m58ldy275k3rfkm2n-libxml2-2.15.1/lib --extra-include-dirs=/nix/store/79z104v3mlzs0f646hfqd6q0h2wz005z-doctest-2.4.12/include --extra-lib-dirs=/nix/store/79z104v3mlzs0f646hfqd6q0h2wz005z-doctest-2.4.12/lib --extra-include-dirs=/nix/store/csql4431q1w9ypflxcaa74r4p1yaii3l-libedit-20251016-3.1-dev/include --extra-lib-dirs=/nix/store/csql4431q1w9ypflxcaa74r4p1yaii3l-libedit-20251016-3.1-dev/lib --extra-lib-dirs=/nix/store/aq6zm20yky7h5qwh7lc1i5w52jh22i9r-libedit-20251016-3.1/lib --extra-include-dirs=/nix/store/qmzqn5l7cgpimlf57hrgxycy2v8ifijv-c-ares-1.34.6-dev/include --extra-lib-dirs=/nix/store/qmzqn5l7cgpimlf57hrgxycy2v8ifijv-c-ares-1.34.6-dev/lib --extra-lib-dirs=/nix/store/d2dk66ngvb345bmg1rs4akqj0wnqlkhf-c-ares-1.34.6/lib --extra-include-dirs=/nix/store/6fl0bl8gqa0bsdlfl03s3l08x3xmgbll-libev-4.33/include --extra-lib-dirs=/nix/store/6fl0bl8gqa0bsdlfl03s3l08x3xmgbll-libev-4.33/lib --extra-include-dirs=/nix/store/7gp2ksp6pl1jl90y23lm2g9nji29fnnq-libunistring-1.4.1-dev/include --extra-include-dirs=/nix/store/7wxwini9iia901jpqyb9qzkmqlwyc88n-libiconv-1.18/include --extra-lib-dirs=/nix/store/7wxwini9iia901jpqyb9qzkmqlwyc88n-libiconv-1.18/lib --extra-lib-dirs=/nix/store/ra2srxhgdi5gdiza4j82v3p38cljgavf-libunistring-1.4.1/lib --extra-include-dirs=/nix/store/vbnmjzbyqyig9ya77r0vc117fzmk8f9n-libxslt-1.1.45-dev/include --extra-lib-dirs=/nix/store/vbnmjzbyqyig9ya77r0vc117fzmk8f9n-libxslt-1.1.45-dev/lib --extra-lib-dirs=/nix/store/wxfz5r34mx8jqx2d15f18hpvyfn48kxa-libxslt-1.1.45/lib --extra-include-dirs=/nix/store/7i9kfic8hjkdfymlvbl4c0ch0bf1cqz5-gettext-0.26/include --extra-lib-dirs=/nix/store/7i9kfic8hjkdfymlvbl4c0ch0bf1cqz5-gettext-0.26/lib --extra-include-dirs=/nix/store/d6dh7sdypw64lf74iv0gwgphvs1dq3fa-libresolv-91-dev/include --extra-lib-dirs=/nix/store/ymxg8vmmk5l8wvs5lld3vl9k3rhvdh59-libresolv-91/lib --extra-include-dirs=/nix/store/ykwz6395vf4gn185zfvkx30avzmap11y-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/3kl23yrdmyy7c8m4fvzg2kilks9ca83s-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/22mhkcy5mpkgsa7k1d04qkxybnkwhqc4-libutil-72/lib
Using Parsec parser
Configuring nix-serve-ng-1.1.0...
Flags chosen: lix=True
Dependency lix-main: using version 2.96.0-dev
Dependency lix-store: using version 2.96.0-dev
Error: Setup:
&#x27;/nix/store/w2b4lad773v6c0lhz86kadhcyxg0vjb8-pkg-config-wrapper-0.29.2/bin/pkg-config&#x27;
exited with an error:
Package libcpuid was not found in the pkg-config search path.
Perhaps you should add the directory containing `libcpuid.pc&#x27;
to the PKG_CONFIG_PATH environment variable
Package &#x27;libcpuid&#x27;, required by &#x27;lix&#x27;, not found
</pre>

lixPackageSets.latest.nix-serve-ng
<pre>[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/b/2i7r3np09dx2kyyipnba0zr3p3/tmp.iSOjmfAYtx/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/5qaj5zsqbprjww3afrws563m79dbjj75-nix-serve-ng-1.1.0-unstable-2026-03-26 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/bb3djp4s808v5dna28aqqmpw9z4dxspv-nix-serve-ng-1.1.0-unstable-2026-03-26-doc/share/doc/nix-serve-ng-1.1.0-unstable-2026-03-26 --with-gcc=clang --package-db=/nix/var/nix/b/2i7r3np09dx2kyyipnba0zr3p3/tmp.iSOjmfAYtx/package.conf.d --ghc-option=-j14 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping -flix --extra-lib-dirs=/nix/store/bhgshgf39gcyxrr75mhn1158317w824d-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qvvfglczwvxbhrx6ssmq1y6qgr8ld0f9-libffi-40/lib --extra-lib-dirs=/nix/store/rmyjb5cx218173jq39mfqs2akba65qq4-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/a85h00app701vf0ggln0r97yayszvwkk-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/pnazzar06qzgcbsln5shjnmrq0krryww-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/hnb6cg3cfrsnhfppiaa6zzpk1i57wzm3-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/7svw39xl7xpp5mz0w4ji1dlfli3kf4rb-boost-1.89.0-dev/include --extra-lib-dirs=/nix/store/7svw39xl7xpp5mz0w4ji1dlfli3kf4rb-boost-1.89.0-dev/lib --extra-lib-dirs=/nix/store/4jlf65fhhfkb6mnrlcbmnrbk4c0szjxp-boost-1.89.0/lib --extra-include-dirs=/nix/store/cmdsqgnjrm7gr7g7dy4l1ws9pskj3hz3-lix-2.95.1-dev/include --extra-lib-dirs=/nix/store/cmdsqgnjrm7gr7g7dy4l1ws9pskj3hz3-lix-2.95.1-dev/lib --extra-include-dirs=/nix/store/8mjm6c4bj82z34s6jiglwpsy0sy5bkyq-boehm-gc-8.2.12-dev/include --extra-lib-dirs=/nix/store/8mjm6c4bj82z34s6jiglwpsy0sy5bkyq-boehm-gc-8.2.12-dev/lib --extra-lib-dirs=/nix/store/2zksq7q8z3wy2dyja5lkadyip95hp11d-boehm-gc-8.2.12/lib --extra-include-dirs=/nix/store/f3ncli0pfw1crwiwzl5ayvbvzy8nlgjx-nlohmann_json-3.12.0/include --extra-lib-dirs=/nix/store/bzz4nim6jx0hr5ral8ymjcjcy12dar3z-lix-2.95.1/lib --extra-include-dirs=/nix/store/0c61x3k92vpri6paimkhaf845ndy6xc2-zlib-1.3.2-dev/include --extra-lib-dirs=/nix/store/7c0c2fbdxhn649hhd3y70rq3804s7jri-zlib-1.3.2/lib --extra-include-dirs=/nix/store/i4pvg0v0aq6zbxjyjrn4qcj9pk0jd09d-bzip2-1.0.8-dev/include --extra-lib-dirs=/nix/store/i4pvg0v0aq6zbxjyjrn4qcj9pk0jd09d-bzip2-1.0.8-dev/lib --extra-lib-dirs=/nix/store/j6qr4h27v25sk9idgwz7kiwx0k4jp3cl-bzip2-1.0.8/lib --extra-include-dirs=/nix/store/4l8729yjln4zhnry763pklqb75dwmrd2-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/a85h00app701vf0ggln0r97yayszvwkk-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/i0hhsvlafn0zx3yl8yfcs714ps5qic00-zstd-1.5.7-dev/include --extra-lib-dirs=/nix/store/i0hhsvlafn0zx3yl8yfcs714ps5qic00-zstd-1.5.7-dev/lib --extra-lib-dirs=/nix/store/xq7dsd7b6x66fn1pqsif0pld0nw6rb33-zstd-1.5.7/lib --extra-include-dirs=/nix/store/zvsdwkgky235dc01akf4y7zd8gx758j4-xz-5.8.2-dev/include --extra-lib-dirs=/nix/store/zvsdwkgky235dc01akf4y7zd8gx758j4-xz-5.8.2-dev/lib --extra-lib-dirs=/nix/store/5q66lvzbahqbxl93zhj4qm44zxy3wr8y-xz-5.8.2/lib --extra-include-dirs=/nix/store/n4s0xlcv0dvz7if7karnlzagchgmrlvx-icu4c-76.1-dev/include --extra-lib-dirs=/nix/store/n4s0xlcv0dvz7if7karnlzagchgmrlvx-icu4c-76.1-dev/lib --extra-lib-dirs=/nix/store/lr18gf971sji4df6yngmr7l530xrdbh9-icu4c-76.1/lib --extra-include-dirs=/nix/store/w0wkgl8z1q745w8dgq5jcmxxzkgzaq3g-brotli-1.2.0-dev/include --extra-lib-dirs=/nix/store/w0wkgl8z1q745w8dgq5jcmxxzkgzaq3g-brotli-1.2.0-dev/lib --extra-lib-dirs=/nix/store/jq438nkz84g5h7q91mfvkbs6ws84nr3d-brotli-1.2.0-lib/lib --extra-include-dirs=/nix/store/2xrq7swcyjrvsbp5wk4qivwbzrqxasxr-curl-8.18.0-dev/include --extra-lib-dirs=/nix/store/2xrq7swcyjrvsbp5wk4qivwbzrqxasxr-curl-8.18.0-dev/lib --extra-include-dirs=/nix/store/2rpl1m5nxpd4jkn95mxl4rlvisg32apj-krb5-1.22.1-dev/include --extra-lib-dirs=/nix/store/2rpl1m5nxpd4jkn95mxl4rlvisg32apj-krb5-1.22.1-dev/lib --extra-lib-dirs=/nix/store/69l3pkqm75s60vxik5gbdz69kv8wx45d-krb5-1.22.1-lib/lib --extra-include-dirs=/nix/store/0n8ymd22pj8j7m2zicaw7fky58rni1mn-nghttp2-1.67.1-dev/include --extra-lib-dirs=/nix/store/0n8ymd22pj8j7m2zicaw7fky58rni1mn-nghttp2-1.67.1-dev/lib --extra-lib-dirs=/nix/store/6539lmb9izq67awsa4vm3d6nz82y8l4a-nghttp2-1.67.1-lib/lib --extra-include-dirs=/nix/store/yb22mc0sxd192bjw7in8w1dhvlzb181s-nghttp3-1.14.0-dev/include --extra-lib-dirs=/nix/store/yb22mc0sxd192bjw7in8w1dhvlzb181s-nghttp3-1.14.0-dev/lib --extra-lib-dirs=/nix/store/iglr7k61h013qw9yyww0f978qk794d67-nghttp3-1.14.0/lib --extra-include-dirs=/nix/store/by2xi0g1fxanb0wlh9zlf69b6bzlcxzl-ngtcp2-1.19.0-dev/include --extra-lib-dirs=/nix/store/by2xi0g1fxanb0wlh9zlf69b6bzlcxzl-ngtcp2-1.19.0-dev/lib --extra-lib-dirs=/nix/store/c15krkm3fjnbxgxx87h2lfzy4anwr024-ngtcp2-1.19.0/lib --extra-include-dirs=/nix/store/hfc4ccbjbvyad3zwnrzyx9866ahj417k-libidn2-2.3.8-dev/include --extra-lib-dirs=/nix/store/hfc4ccbjbvyad3zwnrzyx9866ahj417k-libidn2-2.3.8-dev/lib --extra-lib-dirs=/nix/store/zpmr8qjjh8gkkhlldhfghzfl6ahppbva-libidn2-2.3.8/lib --extra-include-dirs=/nix/store/a1m09nkw4zpqcjhdggiddb333b4z1v0l-openssl-3.6.1-dev/include --extra-lib-dirs=/nix/store/a1m09nkw4zpqcjhdggiddb333b4z1v0l-openssl-3.6.1-dev/lib --extra-lib-dirs=/nix/store/r3p3sm0hljbrznasz9wzxmpgn3brzh5x-openssl-3.6.1/lib --extra-include-dirs=/nix/store/0lrb7s1bw6hsk6cxfj8w5bps5kn9byal-libpsl-0.21.5-dev/include --extra-lib-dirs=/nix/store/0lrb7s1bw6hsk6cxfj8w5bps5kn9byal-libpsl-0.21.5-dev/lib --extra-lib-dirs=/nix/store/ngrr1j1h19wak5d38qkdm84mxl7p0hc4-libpsl-0.21.5/lib --extra-include-dirs=/nix/store/agdyii3r2v4laq6p6s78cq2pvzy8qprr-libssh2-1.11.1-dev/include --extra-lib-dirs=/nix/store/agdyii3r2v4laq6p6s78cq2pvzy8qprr-libssh2-1.11.1-dev/lib --extra-lib-dirs=/nix/store/k28gxc9bckhmznfhvxklnx4agaazclgb-libssh2-1.11.1/lib --extra-lib-dirs=/nix/store/7bxrgix4f88r6xvidyl035vxdbn2rnyk-curl-8.18.0/lib --extra-include-dirs=/nix/store/qyy7lj24l4g8p07j2m1gvnq8yzibdjjq-capnproto-1.4.0/include --extra-lib-dirs=/nix/store/qyy7lj24l4g8p07j2m1gvnq8yzibdjjq-capnproto-1.4.0/lib --extra-include-dirs=/nix/store/g8zy6hkzny91fzszghr5j3aj1bgqvl2q-editline-1.17.1-unstable-2025-05-24-dev/include --extra-lib-dirs=/nix/store/g8zy6hkzny91fzszghr5j3aj1bgqvl2q-editline-1.17.1-unstable-2025-05-24-dev/lib --extra-include-dirs=/nix/store/27isw1415xpv8j8nphr5xpzvh92w1cka-ncurses-6.6-dev/include --extra-lib-dirs=/nix/store/27isw1415xpv8j8nphr5xpzvh92w1cka-ncurses-6.6-dev/lib --extra-lib-dirs=/nix/store/bhgshgf39gcyxrr75mhn1158317w824d-ncurses-6.6/lib --extra-lib-dirs=/nix/store/z8lp9133vq1n7zivvz8mmz7pny9fwldi-editline-1.17.1-unstable-2025-05-24/lib --extra-include-dirs=/nix/store/1kgr3m3cjkjccnpnrcgw2g0l8zx2vhqk-sqlite-3.51.2-dev/include --extra-lib-dirs=/nix/store/1kgr3m3cjkjccnpnrcgw2g0l8zx2vhqk-sqlite-3.51.2-dev/lib --extra-lib-dirs=/nix/store/w4g9wg8n4f85cialnsdwriwlkjdff9b5-sqlite-3.51.2/lib --extra-include-dirs=/nix/store/56ikhinhjvigwm1ml7pg60aj98r7cnjc-gtest-1.17.0-dev/include --extra-lib-dirs=/nix/store/56ikhinhjvigwm1ml7pg60aj98r7cnjc-gtest-1.17.0-dev/lib --extra-lib-dirs=/nix/store/rxsbk5qkk5qx6qpm009r4gkrwndvaw6g-gtest-1.17.0/lib --extra-include-dirs=/nix/store/30c0jnns7i7mwid3m0cxa4p23zak4hac-libarchive-3.8.4-dev/include --extra-lib-dirs=/nix/store/30c0jnns7i7mwid3m0cxa4p23zak4hac-libarchive-3.8.4-dev/lib --extra-lib-dirs=/nix/store/gjpnrpnp9jvhk1ig1m8ims4gpjpm1hl8-libarchive-3.8.4-lib/lib --extra-include-dirs=/nix/store/gl15k2vsr9r4hjaq1msl785a11zrm10m-lowdown-2.0.4-dev/include --extra-lib-dirs=/nix/store/gl15k2vsr9r4hjaq1msl785a11zrm10m-lowdown-2.0.4-dev/lib --extra-lib-dirs=/nix/store/hfpbcqxj9hww04n7ngpwf5qvcx8zn2lz-lowdown-2.0.4-lib/lib --extra-include-dirs=/nix/store/0h60wmcw1lkshxqsbpwggyz4vz2xgbxg-rapidcheck-0-unstable-2023-12-14-dev/include --extra-lib-dirs=/nix/store/0h60wmcw1lkshxqsbpwggyz4vz2xgbxg-rapidcheck-0-unstable-2023-12-14-dev/lib --extra-lib-dirs=/nix/store/0jvspvsib850pzg33vqc9mcaj2li2cmh-rapidcheck-0-unstable-2023-12-14/lib --extra-include-dirs=/nix/store/c8azlfkv46dj0rwm04nljcq47kiip5zs-toml11-4.4.0/include --extra-lib-dirs=/nix/store/c8azlfkv46dj0rwm04nljcq47kiip5zs-toml11-4.4.0/lib --extra-include-dirs=/nix/store/dh5g48h07a2zrwmzs8hc8icmvkp6ay4b-pegtl-3.2.8/include --extra-include-dirs=/nix/store/za09xpqrjskzc0j3cl9v9hnk8lm4yqyh-aws-sdk-cpp-1.11.647-dev/include --extra-lib-dirs=/nix/store/za09xpqrjskzc0j3cl9v9hnk8lm4yqyh-aws-sdk-cpp-1.11.647-dev/lib --extra-include-dirs=/nix/store/i8rhzlw08vwqrb7yfswzx8s1cj6k1qa7-aws-crt-cpp-0.34.3-dev/include --extra-lib-dirs=/nix/store/i8rhzlw08vwqrb7yfswzx8s1cj6k1qa7-aws-crt-cpp-0.34.3-dev/lib --extra-include-dirs=/nix/store/shf546hqx2lg93i4y8b7lb0gl5ln5qyv-aws-c-auth-0.9.1/include --extra-lib-dirs=/nix/store/shf546hqx2lg93i4y8b7lb0gl5ln5qyv-aws-c-auth-0.9.1/lib --extra-include-dirs=/nix/store/44nhy4l8x73c913sknyvlwq2qag1h3r0-aws-c-sdkutils-0.2.4/include --extra-lib-dirs=/nix/store/44nhy4l8x73c913sknyvlwq2qag1h3r0-aws-c-sdkutils-0.2.4/lib --extra-include-dirs=/nix/store/ixm1jw5nhqkb4vbv5hvb2261w0rc3z6d-aws-c-cal-0.9.2/include --extra-lib-dirs=/nix/store/ixm1jw5nhqkb4vbv5hvb2261w0rc3z6d-aws-c-cal-0.9.2/lib --extra-include-dirs=/nix/store/d4vvvmb028j50zvcbli5n3bq0y8kixgc-aws-c-common-0.12.4/include --extra-lib-dirs=/nix/store/d4vvvmb028j50zvcbli5n3bq0y8kixgc-aws-c-common-0.12.4/lib --extra-include-dirs=/nix/store/4c71wh1rb2n8cv8s3fdz860m0dnkmb6n-aws-c-compression-0.3.1/include --extra-lib-dirs=/nix/store/4c71wh1rb2n8cv8s3fdz860m0dnkmb6n-aws-c-compression-0.3.1/lib --extra-include-dirs=/nix/store/g6wkx7im5342nxq3i32j4j5ad7bbwksm-aws-c-event-stream-0.5.7/include --extra-lib-dirs=/nix/store/g6wkx7im5342nxq3i32j4j5ad7bbwksm-aws-c-event-stream-0.5.7/lib --extra-include-dirs=/nix/store/l0vh10xdl1cvww1xf8zp9aqdkgxhhj3i-aws-c-http-0.10.4/include --extra-lib-dirs=/nix/store/l0vh10xdl1cvww1xf8zp9aqdkgxhhj3i-aws-c-http-0.10.4/lib --extra-include-dirs=/nix/store/13dic1nrv43xy033czcgv2xclk7mssjp-aws-c-io-0.22.0/include --extra-lib-dirs=/nix/store/13dic1nrv43xy033czcgv2xclk7mssjp-aws-c-io-0.22.0/lib --extra-include-dirs=/nix/store/7xcna3ii8kzjv1qzzr59k3cpkdjq9s64-aws-c-mqtt-0.13.3/include --extra-lib-dirs=/nix/store/7xcna3ii8kzjv1qzzr59k3cpkdjq9s64-aws-c-mqtt-0.13.3/lib --extra-include-dirs=/nix/store/yfla3m1cnvglbz8y6vdl0ikwc5l4l6xn-aws-c-s3-0.8.7/include --extra-lib-dirs=/nix/store/yfla3m1cnvglbz8y6vdl0ikwc5l4l6xn-aws-c-s3-0.8.7/lib --extra-include-dirs=/nix/store/fpnm2gfa1bmpvb1nmh874bh5igxf571c-aws-checksums-0.2.7/include --extra-lib-dirs=/nix/store/fpnm2gfa1bmpvb1nmh874bh5igxf571c-aws-checksums-0.2.7/lib --extra-include-dirs=/nix/store/ij5abm5ck58y0zmf9lw6fbsrkkawdi8i-s2n-tls-1.6.4-dev/include --extra-lib-dirs=/nix/store/5vg3di84sj07vg0yp7fj4xqlr7pr78iq-s2n-tls-1.6.4/lib --extra-lib-dirs=/nix/store/bz7nfcdj2v8nrx39m4wn5z10f3s0cpi1-aws-crt-cpp-0.34.3/lib --extra-include-dirs=/nix/store/v8ch6ayhfmlgv17gxx336vxhq4ksk7fg-aws-sdk-cpp-1.11.647/include --extra-lib-dirs=/nix/store/v8ch6ayhfmlgv17gxx336vxhq4ksk7fg-aws-sdk-cpp-1.11.647/lib --extra-include-dirs=/nix/store/l3cry05mn6pnsk3k2jrzkiv517g900pp-atf-0.23/include --extra-lib-dirs=/nix/store/l3cry05mn6pnsk3k2jrzkiv517g900pp-atf-0.23/lib --extra-include-dirs=/nix/store/ldqlpynprmavm7x0j7qdpvndx5y0hpz0-bash-5.3p9-dev/include --extra-lib-dirs=/nix/store/ldqlpynprmavm7x0j7qdpvndx5y0hpz0-bash-5.3p9-dev/lib --extra-lib-dirs=/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/lib --extra-include-dirs=/nix/store/7gd2dll1v22qphn4xrfybz42cjgn03yx-lzo-2.10-dev/include --extra-lib-dirs=/nix/store/7gd2dll1v22qphn4xrfybz42cjgn03yx-lzo-2.10-dev/lib --extra-lib-dirs=/nix/store/v8jmkny40crpkhimdqjrdb0bs1ycvbbg-lzo-2.10/lib --extra-include-dirs=/nix/store/z67l0lim5plirgxwicfinhfaq9jsmzja-libxml2-2.15.1-dev/include --extra-lib-dirs=/nix/store/z67l0lim5plirgxwicfinhfaq9jsmzja-libxml2-2.15.1-dev/lib --extra-lib-dirs=/nix/store/2hrh2ci6j0kahh4m58ldy275k3rfkm2n-libxml2-2.15.1/lib --extra-include-dirs=/nix/store/79z104v3mlzs0f646hfqd6q0h2wz005z-doctest-2.4.12/include --extra-lib-dirs=/nix/store/79z104v3mlzs0f646hfqd6q0h2wz005z-doctest-2.4.12/lib --extra-include-dirs=/nix/store/csql4431q1w9ypflxcaa74r4p1yaii3l-libedit-20251016-3.1-dev/include --extra-lib-dirs=/nix/store/csql4431q1w9ypflxcaa74r4p1yaii3l-libedit-20251016-3.1-dev/lib --extra-lib-dirs=/nix/store/aq6zm20yky7h5qwh7lc1i5w52jh22i9r-libedit-20251016-3.1/lib --extra-include-dirs=/nix/store/qmzqn5l7cgpimlf57hrgxycy2v8ifijv-c-ares-1.34.6-dev/include --extra-lib-dirs=/nix/store/qmzqn5l7cgpimlf57hrgxycy2v8ifijv-c-ares-1.34.6-dev/lib --extra-lib-dirs=/nix/store/d2dk66ngvb345bmg1rs4akqj0wnqlkhf-c-ares-1.34.6/lib --extra-include-dirs=/nix/store/6fl0bl8gqa0bsdlfl03s3l08x3xmgbll-libev-4.33/include --extra-lib-dirs=/nix/store/6fl0bl8gqa0bsdlfl03s3l08x3xmgbll-libev-4.33/lib --extra-include-dirs=/nix/store/7gp2ksp6pl1jl90y23lm2g9nji29fnnq-libunistring-1.4.1-dev/include --extra-include-dirs=/nix/store/7wxwini9iia901jpqyb9qzkmqlwyc88n-libiconv-1.18/include --extra-lib-dirs=/nix/store/7wxwini9iia901jpqyb9qzkmqlwyc88n-libiconv-1.18/lib --extra-lib-dirs=/nix/store/ra2srxhgdi5gdiza4j82v3p38cljgavf-libunistring-1.4.1/lib --extra-include-dirs=/nix/store/vbnmjzbyqyig9ya77r0vc117fzmk8f9n-libxslt-1.1.45-dev/include --extra-lib-dirs=/nix/store/vbnmjzbyqyig9ya77r0vc117fzmk8f9n-libxslt-1.1.45-dev/lib --extra-lib-dirs=/nix/store/wxfz5r34mx8jqx2d15f18hpvyfn48kxa-libxslt-1.1.45/lib --extra-include-dirs=/nix/store/7i9kfic8hjkdfymlvbl4c0ch0bf1cqz5-gettext-0.26/include --extra-lib-dirs=/nix/store/7i9kfic8hjkdfymlvbl4c0ch0bf1cqz5-gettext-0.26/lib --extra-include-dirs=/nix/store/d6dh7sdypw64lf74iv0gwgphvs1dq3fa-libresolv-91-dev/include --extra-lib-dirs=/nix/store/ymxg8vmmk5l8wvs5lld3vl9k3rhvdh59-libresolv-91/lib --extra-include-dirs=/nix/store/ykwz6395vf4gn185zfvkx30avzmap11y-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/3kl23yrdmyy7c8m4fvzg2kilks9ca83s-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/22mhkcy5mpkgsa7k1d04qkxybnkwhqc4-libutil-72/lib
Using Parsec parser
Configuring nix-serve-ng-1.1.0...
Flags chosen: lix=True
Dependency lix-main: using version 2.95.1
Dependency lix-store: using version 2.95.1
Error: Setup:
&#x27;/nix/store/w2b4lad773v6c0lhz86kadhcyxg0vjb8-pkg-config-wrapper-0.29.2/bin/pkg-config&#x27;
exited with an error:
Package libcpuid was not found in the pkg-config search path.
Perhaps you should add the directory containing `libcpuid.pc&#x27;
to the PKG_CONFIG_PATH environment variable
Package &#x27;libcpuid&#x27;, required by &#x27;lix&#x27;, not found
</pre>
