From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre: drop
Date: Mon, 26 Oct 2026 00:34:29 +0000
Message-ID: <578893.c6405597127@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893#issuecomment-6405597127
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578893`
Commit: `5f6d3c4717a94055cf6aee4c280a104ee9510578`

---
### `x86_64-linux`

  ⏩ 43 packages marked as broken and skipped:

- coccinelle
- cvehound
- gbforth
- gforth
- comby
- babeldoc
- linuxKernel.packages.linux_6_18.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_7_2.drbd
- linuxKernel.packages.linux_7_3.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_xanmod.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd
- linuxKernel.packages.linux_xanmod_stable.drbd
- linuxPackages.drbd
- linuxPackages_latest.drbd
- ocamlPackages.inifiles
- linuxPackages_xanmod_stable.drbd
- linuxPackages_xanmod.drbd
- linuxKernel.packages.linux_zen.drbd
- linuxPackages_zen.drbd
- ocamlPackages.ocaml_pcre
- ocamlPackages.mparser-pcre
- ocamlPackages_latest.inifiles
- linuxPackages_xanmod_latest.drbd
- ocamlPackages_latest.mparser-pcre
- ocamlPackages_latest.ocaml_pcre
- ocamlPackages.janeStreet.patdiff
- patdiff
- python313Packages.hyperscan
- python314Packages.hyperscan
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches
- ocamlPackages.janeStreet.janestreet_csv
- trafficserver
- ocamlPackages.patdiff
- ocamlPackages_latest.janeStreet.patdiff
- ocamlPackages.janestreet_csv
- ocamlPackages_latest.patdiff
- ocamlPackages_latest.janeStreet.janestreet_csv
- ocamlPackages_latest.janestreet_csv

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- pcre
- tests.pkg-config.defaultPkgConfigPackages.libpcre

  ⏩ 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  ❌ 58 packages failed to build:

- haskellPackages.curryer
- haskellPackages.bugsnag
- haskellPackages.bizzlelude
- haskellPackages.bugsnag-wai
- haskellPackages.arbtt
- haskellPackages.bugsnag-yesod
- haskellPackages.ghc-core
- haskellPackages.fakedata
- haskellPackages.hcoord
- haskellPackages.firefly
- haskellPackages.file-modules
- haskellPackages.heatshrink
- haskellPackages.clash-lib-hedgehog
- haskellPackages.highlighter2
- haskellPackages.esqueleto
- haskellPackages.esqueleto-compat
- haskellPackages.esqueleto-postgis
- haskellPackages.http-trace
- haskellPackages.hmp3-ng
- haskellPackages.hpc-threshold
- haskellPackages.hedgehog-fakedata
- haskellPackages.hs-opentelemetry-instrumentation-persistent-mysql
- haskellPackages.hnix-store-db
- haskellPackages.juandelacosa
- haskellPackages.krank
- haskellPackages.logic-TPTP
- haskellPackages.mysql-json-table
- haskellPackages.mysql-simple
- haskellPackages.pcre-heavy
- haskellPackages.pcre-less
- haskellPackages.pcre-light
- haskellPackages.persistent-mysql
- haskellPackages.lens-regex-pcre
- haskellPackages.persistent-sql-lifted
- haskellPackages.persistent-typed-db
- haskellPackages.misfortune
- haskellPackages.phizzle
- haskellPackages.lambdabot-novelty-plugins
- haskellPackages.regex-pcre
- haskellPackages.regex-easy
- haskellPackages.persistent-pagination
- haskellPackages.string-random
- haskellPackages.rex
- haskellPackages.tagging
- haskellPackages.haskoin-wallet
- haskellPackages.ua-parser
- haskellPackages.validate-input
- haskellPackages.sizes
- haskellPackages.bcp47-orphans
- haskellPackages.test-karya
- krank
- haskellPackages.headroom
- haskellPackages.r3x-haskell-sdk
- haskellPackages.tiktoken
- haskellPackages.microformats2-parser
- haskellPackages.quickcheck-string-random
- haskellPackages.lambdabot
- lambdabot

  ✅ 2 packages built:

- lutris
- lutris-free

---

haskellPackages.pcre-light
<pre>/nix/store/3xs2wv4lvvx1xgihzin1bcpsjjhn57pv-ghc-9.10.3/bin/hpc-ghc-9.10.3
Using hsc2hs version 0.68.10 found on system at:
/nix/store/3xs2wv4lvvx1xgihzin1bcpsjjhn57pv-ghc-9.10.3/bin/hsc2hs-ghc-9.10.3
Using hscolour version 1.25 found on system at:
/nix/store/za7vaxs70c6j3gv64wc6fvg8dm3j9vxx-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/ld
No pkg-config found
Using runghc version 9.10.3 found on system at:
/nix/store/3xs2wv4lvvx1xgihzin1bcpsjjhn57pv-ghc-9.10.3/bin/runghc-9.10.3
Using strip version 2.46 found on system at:
/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/strip
Using tar found on system at:
/nix/store/n318yf1q5vysgh2qn6fd1q8yjy9vmwvh-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependency on a foreign library:
* Missing (or bad) C library: pcre
</pre>

haskellPackages.regex-pcre
<pre>source root is regex-pcre-0.95.0.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;regex-pcre-0.95.0.1/src/Text/Regex/PCRE/Wrap.hsc&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.wNUMj2a1Ha/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.wNUMj2a1Ha/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/r66hwg6nbjc9ld6yrfbj90v2r0ghq46b-regex-pcre-0.95.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/gb5j6cwnfjybplvgvg12avr9dsk370zb-regex-pcre-0.95.0.1-doc/share/doc/regex-pcre-0.95.0.1 --with-gcc=gcc --package-db=/build/tmp.wNUMj2a1Ha/package.conf.d --ghc-option=-j10 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/r9nlzwasmr1hgcbrfzcp2b2cz33scij2-ncurses-6.6/lib --extra-lib-dirs=/nix/store/pfds9zw10xksh0zr7qplqg1lj9avs2gz-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/bvfkqam1y3zmsb3k41iml0zwx13sknjl-elfutils-0.195/lib --extra-lib-dirs=/nix/store/7whfqxz5vs4kn8jiybvdj5k7ib6h4442-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/vbmxpq22lm0hhb37mhykinj45aa0ljc3-numactl-2.0.18/lib
Using Parsec parser
Configuring regex-pcre-0.95.0.1...
Flags chosen: pkg-config=True
Error: [Cabal-7620]
The program &#x27;pkg-config&#x27; version &gt;=0.9.0 is required but it could not be found.
</pre>
