From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.polysemy-plugin: apply patch to support doctest 0.25
Date: Wed, 23 Sep 2026 20:10:19 +0000
Message-ID: <565610.c5802140515@nixpkgs.nixlore.dev>
In-Reply-To: <565610@nixpkgs.nixlore.dev>
References: <565610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565610#issuecomment-5802140515
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565610`
Commit: `34a0be6bb39a973f47cb95ad6477fa761fec02cb`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- haskellPackages.incipit
- haskellPackages.polysemy-conc
- haskellPackages.polysemy-log
- haskellPackages.polysemy-log-di
- haskellPackages.polysemy-process
- haskellPackages.polysemy-resume
- haskellPackages.prelate
- haskellPackages.zeugma

  :white_check_mark: 16 packages built:

- haskellPackages.calamity-commands
- haskellPackages.co-log-polysemy
- haskellPackages.di-polysemy
- haskellPackages.incipit-core
- haskellPackages.polysemy
- haskellPackages.polysemy-check
- haskellPackages.polysemy-chronos
- haskellPackages.polysemy-fs
- haskellPackages.polysemy-mocks
- haskellPackages.polysemy-plugin
- haskellPackages.polysemy-readline
- haskellPackages.polysemy-test
- haskellPackages.polysemy-time
- haskellPackages.polysemy-webserver
- haskellPackages.tdlib
- haskellPackages.tdlib-types

---

haskellPackages.polysemy-resume
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.zSOOVjtUnd/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.zSOOVjtUnd/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/h462h9l6jbri25pn3fsqnlx8qndjsq1a-polysemy-resume-0.9.0.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/m21pic61nncn82br729mvqhmp4c8rjj6-polysemy-resume-0.9.0.2-doc/share/doc/polysemy-resume-0.9.0.2 --with-gcc=gcc --package-db=/build/tmp.zSOOVjtUnd/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/51hxzq3l1qd4gy0r4safnj1y9s0hgs68-ncurses-6.6/lib --extra-lib-dirs=/nix/store/3r5wfb1dl3sfknvy1yringvmap0hxj4r-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/dyxcy223n2jch1kdf35wxcc39qmz8if5-elfutils-0.195/lib --extra-lib-dirs=/nix/store/jxd26cx6cgbjzal3mzw0vcv8pqdbh0bb-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/fcnnn4w7sxx96liivqdsm1alwyh9x00d-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/rbkqar2zk61b41gb0jvg8gxqpa7zpssk-ghc-9.12.4.20260713/lib
Using Parsec parser
Configuring polysemy-resume-0.9.0.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    incipit-core &gt;=0.4.1.0 &amp;&amp; &lt;0.7
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-44e1:Distribution.Simple.Configure
</pre>
