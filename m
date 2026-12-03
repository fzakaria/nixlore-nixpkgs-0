From: "Llamato" <Llamato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fourmolu: 0.19.0.1 -> 0.21.0.0
Date: Thu, 03 Dec 2026 23:26:37 +0000
Message-ID: <597242.c7395555058@nixpkgs.nixlore.dev>
In-Reply-To: <597242@nixpkgs.nixlore.dev>
References: <597242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597242#issuecomment-7395555058
X-GitHub-Login: Llamato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597242`
Commit: `60f2bfd2a4619664d56e6978ecd8c48759d5c6d7`

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- haskellPackages.haskell-language-server (haskell.packages.ghc912.haskell-language-server)
- haskell-language-server
- haskell.packages.ghc910.haskell-language-server

  ✅ 3 packages built:

- haskell.package-list
- haskellPackages.fourmolu
- fourmolu

---

haskellPackages.haskell-language-server
<pre>patching file haskell-language-server.cabal
Hunk #1 succeeded at 1503 (offset -2 lines).
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.xFIrRycFe3/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.xFIrRycFe3/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/298i6mn99rzbrdhs2aldqv4as50b7ic4-haskell-language-server-2.15.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.xFIrRycFe3/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/298i6mn99rzbrdhs2aldqv4as50b7ic4-haskell-language-server-2.15.0.0/lib/ghc-9.12.4.20261102/lib/haskell-language-server-2.15.0.0 --ghc-option=-j10 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --enable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --extra-lib-dirs=/nix/store/75wcbpqsd6rz5gpb3ckkiqr1zdjg2ql7-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/hc242dyfqbp4m466jrjqqs1mkyklf01p-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4a7bqzcajgkpfmnav2bzwcfa55x0s0dj-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/6ih1i87yh4khr4v65k76mj16w5bk12yl-ghc-9.12.4.20261102/lib
Using Parsec parser
Configuring haskell-language-server-2.15.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    fourmolu &gt;=0.14 &amp;&amp; &lt;0.21
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-27b5:Distribution.Simple.Configure
</pre>

haskell.packages.ghc910.haskell-language-server
<pre>patching file haskell-language-server.cabal
Hunk #1 succeeded at 1503 (offset -2 lines).
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.A1xhotuf3w/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.A1xhotuf3w/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/8mdq9hg6l71i9zil2xd0qschr6ac7xcn-haskell-language-server-2.15.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.A1xhotuf3w/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/8mdq9hg6l71i9zil2xd0qschr6ac7xcn-haskell-language-server-2.15.0.0/lib/ghc-9.10.3/lib/haskell-language-server-2.15.0.0 --ghc-option=-j10 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --enable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping -f-hlint --extra-lib-dirs=/nix/store/75wcbpqsd6rz5gpb3ckkiqr1zdjg2ql7-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/hc242dyfqbp4m466jrjqqs1mkyklf01p-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4a7bqzcajgkpfmnav2bzwcfa55x0s0dj-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/4g0976wggm4i5kw1zkv2l3nhjn0r5dwq-ghc-9.10.3/lib
Using Parsec parser
Configuring haskell-language-server-2.15.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    fourmolu &gt;=0.14 &amp;&amp; &lt;0.21
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-064d:Distribution.Simple.Configure
</pre>
