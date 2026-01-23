From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Fri, 23 Jan 2026 19:05:40 +0000
Message-ID: <479504.c3791850029@nixpkgs.nixlore.dev>
In-Reply-To: <479504@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#issuecomment-3791850029
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479504`
Commit: `014331f270c24ad0b40725fca69e702cbc932a52`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskellPackages.dataframe-persistent
- haskellPackages.dataframe-persistent.doc
- haskellPackages.linux-ptrace
- haskellPackages.linux-ptrace.doc

  :white_check_mark: 7 packages built:

- haskell.package-list
- haskellPackages.dataframe
- haskellPackages.dataframe-hasktorch
- haskellPackages.dataframe-hasktorch.doc
- haskellPackages.dataframe.doc
- haskellPackages.ihaskell-dataframe
- haskellPackages.ihaskell-dataframe.doc

---

Error logs: `x86_64-linux`

haskellPackages.dataframe-persistent
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.APCfk3woYh/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.APCfk3woYh/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/gx663svm40pff90i987x2lbyliibwi3v-dataframe-persistent-0.2.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/5nwgz1sxfdi64sl9w6001j4i2h6b05lr-dataframe-persistent-0.2.0.0-doc/share/doc/dataframe-persistent-0.2.0.0 --with-gcc=gcc --package-db=/build/tmp.APCfk3woYh/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/ddranxbikfg4jkf3n1m0a0h9qqxj1vf0-ncurses-6.5/lib --extra-lib-dirs=/nix/store/1z031fwbsc8jhmm7i39r6z6m1xn7rbza-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/vkq85nkpjwxfykbq9j9q3llm3ik1qy0c-elfutils-0.194/lib --extra-lib-dirs=/nix/store/2qzc0x9nm5nwq83svddaybwx806pnlws-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/jm5r6v1x2vyvk2asbkbz5p5clr471h7l-numactl-2.0.18/lib
Using Parsec parser
Configuring dataframe-persistent-0.2.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    dataframe &gt;=0.4 &amp;&amp; &lt;0.5
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-6169:Distribution.Simple.Configure
</pre>

haskellPackages.linux-ptrace
<pre>setupCompileFlags: -package-db=/build/tmp.nXWvtjZWq2/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.nXWvtjZWq2/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/x1l0l9apjyw2wpzfj9hpnf1jlwcq3r93-linux-ptrace-0.1.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/l01klm2fmp6bla3k1bgvyzknwdnkjdck-linux-ptrace-0.1.2-doc/share/doc/linux-ptrace-0.1.2 --with-gcc=gcc --package-db=/build/tmp.nXWvtjZWq2/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/ddranxbikfg4jkf3n1m0a0h9qqxj1vf0-ncurses-6.5/lib --extra-lib-dirs=/nix/store/1z031fwbsc8jhmm7i39r6z6m1xn7rbza-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/vkq85nkpjwxfykbq9j9q3llm3ik1qy0c-elfutils-0.194/lib --extra-lib-dirs=/nix/store/2qzc0x9nm5nwq83svddaybwx806pnlws-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/jm5r6v1x2vyvk2asbkbz5p5clr471h7l-numactl-2.0.18/lib
Using Parsec parser
Warning: linux-ptrace.cabal:13:34: version operators used. To use version
operators the package needs to specify at least &#x27;cabal-version: &gt;= 1.8&#x27;.
Warning: linux-ptrace.cabal:0:0: A package using &#x27;cabal-version: &gt;=1.6&#x27; must
use section syntax. See the Cabal user guide for details.
Configuring linux-ptrace-0.1.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base &gt;=4 &amp;&amp; &lt;4.5, bytestring &gt;=0.9 &amp;&amp; &lt;0.10
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-6169:Distribution.Simple.Configure
</pre>
