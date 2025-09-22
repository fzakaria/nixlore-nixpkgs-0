From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{cabal-cargs,binrep,regression-simple,arbtt,dataframe,patat,monad-bayes}: jailbreak
Date: Mon, 22 Sep 2025 13:38:17 +0000
Message-ID: <444799.c3319099216@nixpkgs.nixlore.dev>
In-Reply-To: <444799@nixpkgs.nixlore.dev>
References: <444799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444799#issuecomment-3319099216
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444799`
Commit: `aec3f76f52fc5f3a62765097f684576a0b12a996`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- haskellPackages.bloomfilter-blocked

  :white_check_mark: 21 packages built:

- haskell.package-list
- haskellPackages.arbtt
- haskellPackages.arbtt.doc
- haskellPackages.binrep
- haskellPackages.binrep-instances
- haskellPackages.binrep-instances.doc
- haskellPackages.binrep.doc
- haskellPackages.cabal-cargs
- haskellPackages.cabal-cargs.bin
- haskellPackages.cabal-cargs.doc
- haskellPackages.dataframe
- haskellPackages.dataframe.doc
- haskellPackages.monad-bayes
- haskellPackages.monad-bayes.data
- haskellPackages.monad-bayes.doc
- haskellPackages.patat
- haskellPackages.patat.doc
- haskellPackages.regression-simple
- haskellPackages.regression-simple.doc
- haskellPackages.tasty-bench-fit
- haskellPackages.tasty-bench-fit.doc

---
### `aarch64-linux`

  :x: 1 package failed to build:

- haskellPackages.bloomfilter-blocked

  :white_check_mark: 21 packages built:

- haskell.package-list
- haskellPackages.arbtt
- haskellPackages.arbtt.doc
- haskellPackages.binrep
- haskellPackages.binrep-instances
- haskellPackages.binrep-instances.doc
- haskellPackages.binrep.doc
- haskellPackages.cabal-cargs
- haskellPackages.cabal-cargs.bin
- haskellPackages.cabal-cargs.doc
- haskellPackages.dataframe
- haskellPackages.dataframe.doc
- haskellPackages.monad-bayes
- haskellPackages.monad-bayes.data
- haskellPackages.monad-bayes.doc
- haskellPackages.patat
- haskellPackages.patat.doc
- haskellPackages.regression-simple
- haskellPackages.regression-simple.doc
- haskellPackages.tasty-bench-fit
- haskellPackages.tasty-bench-fit.doc

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- haskellPackages.bloomfilter-blocked

  :white_check_mark: 21 packages built:

- haskell.package-list
- haskellPackages.arbtt
- haskellPackages.arbtt.doc
- haskellPackages.binrep
- haskellPackages.binrep-instances
- haskellPackages.binrep-instances.doc
- haskellPackages.binrep.doc
- haskellPackages.cabal-cargs
- haskellPackages.cabal-cargs.bin
- haskellPackages.cabal-cargs.doc
- haskellPackages.dataframe
- haskellPackages.dataframe.doc
- haskellPackages.monad-bayes
- haskellPackages.monad-bayes.data
- haskellPackages.monad-bayes.doc
- haskellPackages.patat
- haskellPackages.patat.doc
- haskellPackages.regression-simple
- haskellPackages.regression-simple.doc
- haskellPackages.tasty-bench-fit
- haskellPackages.tasty-bench-fit.doc

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- haskellPackages.bloomfilter-blocked

  :white_check_mark: 21 packages built:

- haskell.package-list
- haskellPackages.arbtt
- haskellPackages.arbtt.doc
- haskellPackages.binrep
- haskellPackages.binrep-instances
- haskellPackages.binrep-instances.doc
- haskellPackages.binrep.doc
- haskellPackages.cabal-cargs
- haskellPackages.cabal-cargs.bin
- haskellPackages.cabal-cargs.doc
- haskellPackages.dataframe
- haskellPackages.dataframe.doc
- haskellPackages.monad-bayes
- haskellPackages.monad-bayes.data
- haskellPackages.monad-bayes.doc
- haskellPackages.patat
- haskellPackages.patat.doc
- haskellPackages.regression-simple
- haskellPackages.regression-simple.doc
- haskellPackages.tasty-bench-fit
- haskellPackages.tasty-bench-fit.doc

---

Error logs: `x86_64-linux`

haskellPackages.bloomfilter-blocked
<pre>[ 4 of 10] Compiling Data.BloomFilter.Blocked.Calc ( src/Data/BloomFilter/Blocked/Calc.hs, dist/build/Data/BloomFilter/Blocked/Calc.p_o )
[ 5 of 10] Compiling Data.BloomFilter.Hash ( src/Data/BloomFilter/Hash.hs, dist/build/Data/BloomFilter/Hash.p_o )
[ 6 of 10] Compiling Data.BloomFilter.Classic.Internal ( src/Data/BloomFilter/Classic/Internal.hs, dist/build/Data/BloomFilter/Classic/Internal.p_o )
[ 7 of 10] Compiling Data.BloomFilter.Classic ( src/Data/BloomFilter/Classic.hs, dist/build/Data/BloomFilter/Classic.p_o )
[ 8 of 10] Compiling Data.BloomFilter ( src/Data/BloomFilter.hs, dist/build/Data/BloomFilter.p_o )
[ 9 of 10] Compiling Data.BloomFilter.Blocked.Internal ( src/Data/BloomFilter/Blocked/Internal.hs, dist/build/Data/BloomFilter/Blocked/Internal.p_o )
[10 of 10] Compiling Data.BloomFilter.Blocked ( src/Data/BloomFilter/Blocked.hs, dist/build/Data/BloomFilter/Blocked.p_o )
Preprocessing test suite 'tests' for bloomfilter-blocked-0.1.0.0...
Building test suite 'tests' for bloomfilter-blocked-0.1.0.0...
[1 of 1] Compiling Main             ( tests/bloomfilter-tests.hs, dist/build/tests/tests-tmp/Main.o )
[2 of 2] Linking dist/build/tests/tests
Preprocessing test suite 'fpr-calc' for bloomfilter-blocked-0.1.0.0...
Building test suite 'fpr-calc' for bloomfilter-blocked-0.1.0.0...
[1 of 1] Compiling Main             ( tests/fpr-calc.hs, dist/build/fpr-calc/fpr-calc-tmp/Main.o )
tests/fpr-calc.hs:144:24: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope: splitGen :: StdGen -> (StdGen, StdGen)
    |
144 |     let (!g01, !g02) = splitGen g0
    |                        ^^^^^^^^
</pre>

---

Error logs: `aarch64-linux`

haskellPackages.bloomfilter-blocked
<pre>[ 8 of 10] Compiling Data.BloomFilter ( src/Data/BloomFilter.hs, dist/build/Data/BloomFilter.p_o )
[ 9 of 10] Compiling Data.BloomFilter.Blocked.Internal ( src/Data/BloomFilter/Blocked/Internal.hs, dist/build/Data/BloomFilter/Blocked/Internal.p_o )
[10 of 10] Compiling Data.BloomFilter.Blocked ( src/Data/BloomFilter/Blocked.hs, dist/build/Data/BloomFilter/Blocked.p_o )
Preprocessing test suite 'spell' for bloomfilter-blocked-0.1.0.0...
Building test suite 'spell' for bloomfilter-blocked-0.1.0.0...
[1 of 1] Compiling Main             ( examples/spell.hs, dist/build/spell/spell-tmp/Main.o )
[2 of 2] Linking dist/build/spell/spell
Preprocessing test suite 'tests' for bloomfilter-blocked-0.1.0.0...
Building test suite 'tests' for bloomfilter-blocked-0.1.0.0...
[1 of 1] Compiling Main             ( tests/bloomfilter-tests.hs, dist/build/tests/tests-tmp/Main.o )
[2 of 2] Linking dist/build/tests/tests
Preprocessing test suite 'fpr-calc' for bloomfilter-blocked-0.1.0.0...
Building test suite 'fpr-calc' for bloomfilter-blocked-0.1.0.0...
[1 of 1] Compiling Main             ( tests/fpr-calc.hs, dist/build/fpr-calc/fpr-calc-tmp/Main.o )
tests/fpr-calc.hs:144:24: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope: splitGen :: StdGen -> (StdGen, StdGen)
    |
144 |     let (!g01, !g02) = splitGen g0
    |                        ^^^^^^^^
</pre>

---

Error logs: `x86_64-darwin`

haskellPackages.bloomfilter-blocked
<pre>/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(plt_aarch64.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(PEi386.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(elf_got.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(elf_plt.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(elf_plt_aarch64.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(elf_plt_arm.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(elf_reloc.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(elf_reloc_aarch64.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(elf_tlsgd.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(elf_util.o) has no symbols
/nix/store/rh74imllm5hlbahgznjpkigrl6xn8r55-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib: file: dist/build/libHSbloomfilter-blocked-0.1.0.0-LGHclWDNTnAC58esE3upoP-ghc9.10.3.a(Sanity.o) has no symbols
Preprocessing test suite 'fpr-calc' for bloomfilter-blocked-0.1.0.0...
Building test suite 'fpr-calc' for bloomfilter-blocked-0.1.0.0...
[1 of 1] Compiling Main             ( tests/fpr-calc.hs, dist/build/fpr-calc/fpr-calc-tmp/Main.o )
tests/fpr-calc.hs:144:24: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope: splitGen :: StdGen -> (StdGen, StdGen)
    |
144 |     let (!g01, !g02) = splitGen g0
    |                        ^^^^^^^^
</pre>

---

Error logs: `aarch64-darwin`

haskellPackages.bloomfilter-blocked
<pre>[ 8 of 10] Compiling Data.BloomFilter ( src/Data/BloomFilter.hs, dist/build/Data/BloomFilter.p_o )
[ 9 of 10] Compiling Data.BloomFilter.Blocked.Internal ( src/Data/BloomFilter/Blocked/Internal.hs, dist/build/Data/BloomFilter/Blocked/Internal.p_o )
[10 of 10] Compiling Data.BloomFilter.Blocked ( src/Data/BloomFilter/Blocked.hs, dist/build/Data/BloomFilter/Blocked.p_o )
Preprocessing test suite 'tests' for bloomfilter-blocked-0.1.0.0...
Building test suite 'tests' for bloomfilter-blocked-0.1.0.0...
[1 of 1] Compiling Main             ( tests/bloomfilter-tests.hs, dist/build/tests/tests-tmp/Main.o )
[2 of 2] Linking dist/build/tests/tests
Preprocessing test suite 'spell' for bloomfilter-blocked-0.1.0.0...
Building test suite 'spell' for bloomfilter-blocked-0.1.0.0...
[1 of 1] Compiling Main             ( examples/spell.hs, dist/build/spell/spell-tmp/Main.o )
[2 of 2] Linking dist/build/spell/spell
Preprocessing test suite 'fpr-calc' for bloomfilter-blocked-0.1.0.0...
Building test suite 'fpr-calc' for bloomfilter-blocked-0.1.0.0...
[1 of 1] Compiling Main             ( tests/fpr-calc.hs, dist/build/fpr-calc/fpr-calc-tmp/Main.o )
tests/fpr-calc.hs:144:24: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope: splitGen :: StdGen -> (StdGen, StdGen)
    |
144 |     let (!g01, !g02) = splitGen g0
    |                        ^^^^^^^^
</pre>
