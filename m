From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.PortMidi: stop using vendored lib, drop obsolete patches
Date: Tue, 01 Dec 2026 08:15:23 +0000
Message-ID: <595991.c7305077318@nixpkgs.nixlore.dev>
In-Reply-To: <595991@nixpkgs.nixlore.dev>
References: <595991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595991#issuecomment-7305077318
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595991`
Commit: `5fca0e7614cf6b35a3614c5c9b116d67af4edeea`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- haskellPackages.Euterpea
- haskellPackages.Jazzkell
- haskellPackages.Kulitta
- haskellPackages.HSoM

  ✅ 4 packages built:

- haskellPackages.PortMidi
- haskellPackages.portmidi-utility
- haskellPackages.PortMidi-simple
- haskellPackages.essence-of-live-coding-PortMidi

---
### `aarch64-linux`

  ❌ 4 packages failed to build:

- haskellPackages.Euterpea
- haskellPackages.Jazzkell
- haskellPackages.Kulitta
- haskellPackages.HSoM

  ✅ 4 packages built:

- haskellPackages.PortMidi
- haskellPackages.PortMidi-simple
- haskellPackages.portmidi-utility
- haskellPackages.essence-of-live-coding-PortMidi

---

haskellPackages.Euterpea
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Replace Cabal file with edited version from mirror://hackage/Euterpea-2.0.7/revision/2.cabal.
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.R33k68Qp7h/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.R33k68Qp7h/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/rddq491awida2539kskj46sffnfiq9kk-Euterpea-2.0.7 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/f152sb6v4lk6ack3rgiw4v2gjmx4gg0l-Euterpea-2.0.7-doc/share/doc/Euterpea-2.0.7 --with-gcc=gcc --package-db=/build/tmp.R33k68Qp7h/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib
Using Parsec parser
Configuring Euterpea-2.0.7...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    PortMidi ==0.2.0.0, random &gt;=1.0.1.1 &amp;&amp; &lt;=1.3
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-bb32:Distribution.Simple.Configure
</pre>

---

haskellPackages.Euterpea
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Replace Cabal file with edited version from mirror://hackage/Euterpea-2.0.7/revision/2.cabal.
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.V2rqWimuXK/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.V2rqWimuXK/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/snlfnif419yvn3by5li346hk01h7vqw7-Euterpea-2.0.7 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/n83i2qw1kcmixbv9xj33zibnxwfd2jj9-Euterpea-2.0.7-doc/share/doc/Euterpea-2.0.7 --with-gcc=gcc --package-db=/build/tmp.V2rqWimuXK/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/75wcbpqsd6rz5gpb3ckkiqr1zdjg2ql7-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/hc242dyfqbp4m466jrjqqs1mkyklf01p-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4a7bqzcajgkpfmnav2bzwcfa55x0s0dj-numactl-2.0.18/lib
Using Parsec parser
Configuring Euterpea-2.0.7...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    PortMidi ==0.2.0.0, random &gt;=1.0.1.1 &amp;&amp; &lt;=1.3
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-27b5:Distribution.Simple.Configure
</pre>
