From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.hpqtypes: fix passing libpq as lib
Date: Fri, 10 Oct 2025 12:17:37 +0000
Message-ID: <450594.c3389783595@nixpkgs.nixlore.dev>
In-Reply-To: <450594@nixpkgs.nixlore.dev>
References: <450594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450594#issuecomment-3389783595
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450594`
Commit: `4a87fd5a1e2cc4bbf32b197127c04cebe9cb164c`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskellPackages.hpqtypes-effectful
- haskellPackages.hpqtypes-effectful.doc
- haskellPackages.log
- haskellPackages.log.doc

  :white_check_mark: 11 packages built:

- haskell.package-list
- haskellPackages.consumers
- haskellPackages.consumers-metrics-prometheus
- haskellPackages.consumers-metrics-prometheus.doc
- haskellPackages.consumers.doc
- haskellPackages.hpqtypes
- haskellPackages.hpqtypes-extras
- haskellPackages.hpqtypes-extras.doc
- haskellPackages.hpqtypes.doc
- haskellPackages.log-postgres
- haskellPackages.log-postgres.doc

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- haskellPackages.hpqtypes-effectful
- haskellPackages.hpqtypes-effectful.doc
- haskellPackages.log
- haskellPackages.log.doc

  :white_check_mark: 11 packages built:

- haskell.package-list
- haskellPackages.consumers
- haskellPackages.consumers-metrics-prometheus
- haskellPackages.consumers-metrics-prometheus.doc
- haskellPackages.consumers.doc
- haskellPackages.hpqtypes
- haskellPackages.hpqtypes-extras
- haskellPackages.hpqtypes-extras.doc
- haskellPackages.hpqtypes.doc
- haskellPackages.log-postgres
- haskellPackages.log-postgres.doc

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- haskellPackages.hpqtypes-effectful
- haskellPackages.hpqtypes-effectful.doc
- haskellPackages.log
- haskellPackages.log.doc

  :white_check_mark: 11 packages built:

- haskell.package-list
- haskellPackages.consumers
- haskellPackages.consumers-metrics-prometheus
- haskellPackages.consumers-metrics-prometheus.doc
- haskellPackages.consumers.doc
- haskellPackages.hpqtypes
- haskellPackages.hpqtypes-extras
- haskellPackages.hpqtypes-extras.doc
- haskellPackages.hpqtypes.doc
- haskellPackages.log-postgres
- haskellPackages.log-postgres.doc

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- haskellPackages.hpqtypes-effectful
- haskellPackages.hpqtypes-effectful.doc
- haskellPackages.log
- haskellPackages.log.doc

  :white_check_mark: 11 packages built:

- haskell.package-list
- haskellPackages.consumers
- haskellPackages.consumers-metrics-prometheus
- haskellPackages.consumers-metrics-prometheus.doc
- haskellPackages.consumers.doc
- haskellPackages.hpqtypes
- haskellPackages.hpqtypes-extras
- haskellPackages.hpqtypes-extras.doc
- haskellPackages.hpqtypes.doc
- haskellPackages.log-postgres
- haskellPackages.log-postgres.doc

---

Error logs: `x86_64-linux`

haskellPackages.hpqtypes-effectful
<pre>      throwIO, called at ./Control/Concurrent/Async.hs:110:7 in tasty-1.5.3-JfxAZyRAcVHwfiavjCw1J:Control.Concurrent.Async

    Use -p &#x27;/test withFrozenLastQuery/&#x27; to rerun this test only.
  test connection stats retrieval with new connection: FAIL
    Exception: DATABASE_URL environment variable is not set
    CallStack (from HasCallStack):
      error, called at test/Main.hs:101:20 in hpqtypes-effectful-1.0.2.0-DswYtJGuPOlDfl4OhHWBPZ-test:Main
    HasCallStack backtrace:
      collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
      toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
      throwIO, called at ./Control/Concurrent/Async.hs:110:7 in tasty-1.5.3-JfxAZyRAcVHwfiavjCw1J:Control.Concurrent.Async

    Use -p &#x27;/test connection stats retrieval with new connection/&#x27; to rerun this test only.

3 out of 3 tests failed (0.00s)
Test suite test: FAIL
Test suite logged to: dist/test/hpqtypes-effectful-1.0.2.0-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.log
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.uPgIyygjkv/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.uPgIyygjkv/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/bzxwxxn3i33s138s8li5qjcdzvwgc0hb-log-0.9.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/qlixhci3nm3mbll0kaia02cfb995psss-log-0.9.0.1-doc/share/doc/log-0.9.0.1 --with-gcc=gcc --package-db=/build/tmp.uPgIyygjkv/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/lm4wm3f4ynilxw8yvgqq0hj2ng8ky9xy-ncurses-6.5/lib --extra-lib-dirs=/nix/store/jwjf14rgh6ms0vn2c4qvx2b6h97cg3ps-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/5vlqyz0yh8rgb81m58kq3qjn6d5qabmn-elfutils-0.193/lib --extra-lib-dirs=/nix/store/k8bqvzzw3xll9sjkai15skrj7ab4f8gg-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/w6qs78naqpp32ffdknxa9vdp4z1r4v9r-numactl-2.0.18/lib
Using Parsec parser
Configuring log-0.9.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    log-base &gt;=0.7.1.1 &amp;&amp; &lt;0.9,
    log-elasticsearch &gt;=0.9.0.1 &amp;&amp; &lt;0.10,
    log-postgres &gt;=0.7.0.1 &amp;&amp; &lt;0.9
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-9b2d:Distribution.Simple.Configure
</pre>

---

Error logs: `aarch64-linux`

haskellPackages.hpqtypes-effectful
<pre>      throwIO, called at ./Control/Concurrent/Async.hs:110:7 in tasty-1.5.3-JjDzdrO5IeE4SEyWWLIvIs:Control.Concurrent.Async

    Use -p &#x27;/test withFrozenLastQuery/&#x27; to rerun this test only.
  test connection stats retrieval with new connection: FAIL
    Exception: DATABASE_URL environment variable is not set
    CallStack (from HasCallStack):
      error, called at test/Main.hs:101:20 in hpqtypes-effectful-1.0.2.0-Lg5pWqPUqceCxi6H9zOGdj-test:Main
    HasCallStack backtrace:
      collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
      toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
      throwIO, called at ./Control/Concurrent/Async.hs:110:7 in tasty-1.5.3-JjDzdrO5IeE4SEyWWLIvIs:Control.Concurrent.Async

    Use -p &#x27;/test connection stats retrieval with new connection/&#x27; to rerun this test only.

3 out of 3 tests failed (0.00s)
Test suite test: FAIL
Test suite logged to: dist/test/hpqtypes-effectful-1.0.2.0-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.log
<pre>Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.CZIZKaB42p/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.CZIZKaB42p/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/agpwhln24bmknhnxdy14jr3jw2hmz1zk-log-0.9.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/nvcr21l2xwp6hcrfjzdyw6d0ykfcd0hd-log-0.9.0.1-doc/share/doc/log-0.9.0.1 --with-gcc=gcc --package-db=/build/tmp.CZIZKaB42p/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/ma06hf31mizi65j7n7zk64ysdvx9zsqm-ncurses-6.5/lib --extra-lib-dirs=/nix/store/l1zxfz81405jdmglgr6ihikrlgna7gqk-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/7vkzmxsx48ghf5i39630iayhc43rwklp-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4jjv62b7i7r47ydg1yix5di6b3c2jcz9-numactl-2.0.18/lib
Using Parsec parser
Configuring log-0.9.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    log-base &gt;=0.7.1.1 &amp;&amp; &lt;0.9,
    log-elasticsearch &gt;=0.9.0.1 &amp;&amp; &lt;0.10,
    log-postgres &gt;=0.7.0.1 &amp;&amp; &lt;0.9
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-8ade:Distribution.Simple.Configure
</pre>

---

Error logs: `x86_64-darwin`

haskellPackages.hpqtypes-effectful
<pre>      throwIO, called at ./Control/Concurrent/Async.hs:110:7 in tasty-1.5.3-8CyfrIsAG1t5mK4PmbEqU7:Control.Concurrent.Async

    Use -p &#x27;/test withFrozenLastQuery/&#x27; to rerun this test only.
  test connection stats retrieval with new connection: FAIL
    Exception: DATABASE_URL environment variable is not set
    CallStack (from HasCallStack):
      error, called at test/Main.hs:101:20 in hpqtypes-effectful-1.0.2.0-PAvIgY6Bi1B0Z2kNEPMAO-test:Main
    HasCallStack backtrace:
      collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
      toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
      throwIO, called at ./Control/Concurrent/Async.hs:110:7 in tasty-1.5.3-8CyfrIsAG1t5mK4PmbEqU7:Control.Concurrent.Async

    Use -p &#x27;/test connection stats retrieval with new connection/&#x27; to rerun this test only.

3 out of 3 tests failed (0.00s)
Test suite test: FAIL
Test suite logged to: dist/test/hpqtypes-effectful-1.0.2.0-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.log
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-55618-3481687460/tmp.RDXjkd24e3/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-55618-3481687460/tmp.RDXjkd24e3/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/w5da92ya9bdrm6yawwswf47qxy2q4vc9-log-0.9.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/8zn24bd569bd78xwifbrqvzhw4j8vdf1-log-0.9.0.1-doc/share/doc/log-0.9.0.1 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-55618-3481687460/tmp.RDXjkd24e3/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5x83y6qzlmgwiii8hga5522df4ibjzvi-ncurses-6.5/lib --extra-lib-dirs=/nix/store/0xsp4slb5x1g35pnypvzyff9h5672jbr-libffi-39/lib --extra-lib-dirs=/nix/store/w2f81k7jvsr7l8vzgynfxi7b0mgcd7pn-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/9digjvqvhpnkhg8bc1d7k86g8bqymp2p-libiconv-109/lib --extra-include-dirs=/nix/store/b4fhdw54iry97k2cx758xmmjmawmwbhv-libcxx-19.1.2+apple-sdk-15.5/include --extra-lib-dirs=/nix/store/b4fhdw54iry97k2cx758xmmjmawmwbhv-libcxx-19.1.2+apple-sdk-15.5/lib --extra-include-dirs=/nix/store/r844100ks1fbdp29xddn55qjbxqfj766-compiler-rt-libc-21.1.1-dev/include --extra-lib-dirs=/nix/store/mm1vjj1v01rd3jx54c9l8f3glnji0yrg-compiler-rt-libc-21.1.1/lib --extra-include-dirs=/nix/store/c1m5b901gfsqv907szn6h3yw4b5al4gv-libiconv-109-dev/include --extra-lib-dirs=/nix/store/9digjvqvhpnkhg8bc1d7k86g8bqymp2p-libiconv-109/lib --extra-include-dirs=/nix/store/p9wfgkrqiy1bshd6rh1llh0j4km64v9s-libresolv-83-dev/include --extra-lib-dirs=/nix/store/b8cny9ng6himysxgzs78gy0mf7gj8jgr-libresolv-83/lib --extra-include-dirs=/nix/store/i0jjki1ml5hjkhvy6fmgkh8w1zzdfj35-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/0lchn4clfvilgh16pfr3wzdnahfq1sfl-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s96w2qxif339rlcfdpsb4d2arrg1zk12-libutil-72/lib --extra-include-dirs=/nix/store/g3x8a95js4r78a2wi8djab19piy1ndci-cups-headers-2.4.14/include --extra-lib-dirs=/nix/store/dc5nw6xfzaj5m8mlgrd94wqfzkwz6jch-Csu-88/lib
Using Parsec parser
Configuring log-0.9.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    log-base &gt;=0.7.1.1 &amp;&amp; &lt;0.9,
    log-elasticsearch &gt;=0.9.0.1 &amp;&amp; &lt;0.10,
    log-postgres &gt;=0.7.0.1 &amp;&amp; &lt;0.9
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-cdbb:Distribution.Simple.Configure
</pre>

---

Error logs: `aarch64-darwin`

haskellPackages.hpqtypes-effectful
<pre>      throwIO, called at ./Control/Concurrent/Async.hs:110:7 in tasty-1.5.3-Hs8n8vBwnRT6Hq1GTy0Aca:Control.Concurrent.Async

    Use -p &#x27;/test withFrozenLastQuery/&#x27; to rerun this test only.
  test connection stats retrieval with new connection: FAIL
    Exception: DATABASE_URL environment variable is not set
    CallStack (from HasCallStack):
      error, called at test/Main.hs:101:20 in hpqtypes-effectful-1.0.2.0-JEBtyt8hYLn4AM9xNStrJK-test:Main
    HasCallStack backtrace:
      collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
      toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
      throwIO, called at ./Control/Concurrent/Async.hs:110:7 in tasty-1.5.3-Hs8n8vBwnRT6Hq1GTy0Aca:Control.Concurrent.Async

    Use -p &#x27;/test connection stats retrieval with new connection/&#x27; to rerun this test only.

3 out of 3 tests failed (0.00s)
Test suite test: FAIL
Test suite logged to: dist/test/hpqtypes-effectful-1.0.2.0-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.log
<pre>Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-46548-2719649521/tmp.DBKY4bPYVf/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-46548-2719649521/tmp.DBKY4bPYVf/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/m4s4bklxi0bldw8ir1clxy10049xx26a-log-0.9.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/wxjv4y5ms8606lp0h2jw37m7r9vvkrsw-log-0.9.0.1-doc/share/doc/log-0.9.0.1 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-46548-2719649521/tmp.DBKY4bPYVf/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/sxh93rfmwqwpszlck4ww4qhk8i1q0177-ncurses-6.5/lib --extra-lib-dirs=/nix/store/mjri2dp2gndvl1hw0v6kfj170y3acdh2-libffi-39/lib --extra-lib-dirs=/nix/store/6rws1yk18sf9bhwnm4z8wcd90h4v05la-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/2ilm1l0xy457r1py73n1sxh2c8pc1sq1-libiconv-109/lib --extra-include-dirs=/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/include --extra-lib-dirs=/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/lib --extra-include-dirs=/nix/store/pmdfyg9p1khj6lr7ag3bk977nzr3b224-compiler-rt-libc-21.1.1-dev/include --extra-lib-dirs=/nix/store/hr6il1pbhrvk254z76kqysn9mrsm6j2b-compiler-rt-libc-21.1.1/lib --extra-include-dirs=/nix/store/srzyrjf2877dpf5bcik2cdjs9ncbj9vq-libiconv-109-dev/include --extra-lib-dirs=/nix/store/2ilm1l0xy457r1py73n1sxh2c8pc1sq1-libiconv-109/lib --extra-include-dirs=/nix/store/h78d83qjaks35k9i7ilrxr5kj3p1gl8b-libresolv-83-dev/include --extra-lib-dirs=/nix/store/ws6znp1srbqngwjv98hmknmmq4kvrv87-libresolv-83/lib --extra-include-dirs=/nix/store/5wp7szks03dgggwsshrlf8vr2n2km3a9-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/7g7r9mp19k0bpcb3dg36grsv95g0c1sb-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/liv6kc1418pdgymwi6h8s9w4gl7h4b5b-libutil-72/lib --extra-include-dirs=/nix/store/0a0cdvyh733k8x3qzmq227lvif49y31g-cups-headers-2.4.14/include
Using Parsec parser
Configuring log-0.9.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    log-base &gt;=0.7.1.1 &amp;&amp; &lt;0.9,
    log-elasticsearch &gt;=0.9.0.1 &amp;&amp; &lt;0.10,
    log-postgres &gt;=0.7.0.1 &amp;&amp; &lt;0.9
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-c9e2:Distribution.Simple.Configure
</pre>
