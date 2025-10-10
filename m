From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.hpqtypes: fix passing libpq as lib
Date: Fri, 10 Oct 2025 11:24:01 +0000
Message-ID: <450594.c3389489991@nixpkgs.nixlore.dev>
In-Reply-To: <450594@nixpkgs.nixlore.dev>
References: <450594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450594#issuecomment-3389489991
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450594`
Commit: `570508f0d65ee37bd7ddb9f3facab3b4b8e77684`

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

  :white_check_mark: 1 package built:

- haskell.package-list

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- haskell.package-list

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
setupCompileFlags: -package-db=/build/tmp.B85adTXPHT/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.B85adTXPHT/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/bzxwxxn3i33s138s8li5qjcdzvwgc0hb-log-0.9.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/qlixhci3nm3mbll0kaia02cfb995psss-log-0.9.0.1-doc/share/doc/log-0.9.0.1 --with-gcc=gcc --package-db=/build/tmp.B85adTXPHT/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/lm4wm3f4ynilxw8yvgqq0hj2ng8ky9xy-ncurses-6.5/lib --extra-lib-dirs=/nix/store/jwjf14rgh6ms0vn2c4qvx2b6h97cg3ps-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/5vlqyz0yh8rgb81m58kq3qjn6d5qabmn-elfutils-0.193/lib --extra-lib-dirs=/nix/store/k8bqvzzw3xll9sjkai15skrj7ab4f8gg-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/w6qs78naqpp32ffdknxa9vdp4z1r4v9r-numactl-2.0.18/lib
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
setupCompileFlags: -package-db=/build/tmp.fmYf6OoSzn/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.fmYf6OoSzn/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/agpwhln24bmknhnxdy14jr3jw2hmz1zk-log-0.9.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/nvcr21l2xwp6hcrfjzdyw6d0ykfcd0hd-log-0.9.0.1-doc/share/doc/log-0.9.0.1 --with-gcc=gcc --package-db=/build/tmp.fmYf6OoSzn/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/ma06hf31mizi65j7n7zk64ysdvx9zsqm-ncurses-6.5/lib --extra-lib-dirs=/nix/store/l1zxfz81405jdmglgr6ihikrlgna7gqk-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/7vkzmxsx48ghf5i39630iayhc43rwklp-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4jjv62b7i7r47ydg1yix5di6b3c2jcz9-numactl-2.0.18/lib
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
