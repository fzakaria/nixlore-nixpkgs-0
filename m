From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.text-icu: skip flaky t_blockCode test
Date: Sun, 26 Jul 2026 14:30:36 +0000
Message-ID: <545967.c5083905006@nixpkgs.nixlore.dev>
In-Reply-To: <545967@nixpkgs.nixlore.dev>
References: <545967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545967#issuecomment-5083905006
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545967`
Commit: `d4fadf1842ed79b547977549ce41f72f5bd02091`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- haskellPackages.binrep
- haskellPackages.binrep-instances
- haskellPackages.hsendxmpp

  :white_check_mark: 24 packages built:

- haskellPackages.ety
- haskellPackages.fast-tagsoup
- haskellPackages.ihp
- haskellPackages.ihp-datasync
- haskellPackages.ihp-datasync-typescript
- haskellPackages.ihp-graphql
- haskellPackages.ihp-hspec
- haskellPackages.ihp-ide
- haskellPackages.ihp-job-dashboard
- haskellPackages.ihp-mail
- haskellPackages.ihp-schema-compiler
- haskellPackages.ihp-sitemap
- haskellPackages.ihp-ssc
- haskellPackages.ihp-typed-sql
- haskellPackages.ihp-welcome
- haskellPackages.ihp-zip
- haskellPackages.pontarius-xmpp
- haskellPackages.pontarius-xmpp-extras
- haskellPackages.slugger
- haskellPackages.snowball
- haskellPackages.sphinx
- haskellPackages.stringprep
- haskellPackages.text-icu
- haskellPackages.text-regex-replace

---

haskellPackages.hsendxmpp
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.WBcAd5J6ux/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.WBcAd5J6ux/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/kyghnqf5yi0w219yh289pb3dnpzma8ws-hsendxmpp-0.1.3.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/2a8mddp7v60wlp06arv3ikwlsr8735lm-hsendxmpp-0.1.3.3-doc/share/doc/hsendxmpp-0.1.3.3 --with-gcc=gcc --package-db=/build/tmp.WBcAd5J6ux/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --extra-lib-dirs=/nix/store/2y6fj2my9gaai48mv9mgycp9wmb0kv8a-ncurses-6.6/lib --extra-lib-dirs=/nix/store/mxnpbgw26054cgy20vbnwr2lkdqd5x5k-libffi-3.7.0/lib --extra-lib-dirs=/nix/store/b9g8jp65n9whw1yf0w05fgpiljnd3gg5-elfutils-0.195/lib --extra-lib-dirs=/nix/store/hd4cbx3hbjsmfyvw68y02gp4rcvs150s-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/k2dh5vgdj80pv26d67jngqiciylzsvcg-numactl-2.0.18/lib
Using Parsec parser
Configuring hsendxmpp-0.1.3.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    tls &gt;=1.5.5 &amp;&amp; &lt;2.2
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-3f08:Distribution.Simple.Configure
</pre>
