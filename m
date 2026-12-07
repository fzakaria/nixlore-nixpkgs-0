From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.9.0 -> 2.9.1
Date: Mon, 07 Dec 2026 23:07:35 +0000
Message-ID: <598979.c7499016020@nixpkgs.nixlore.dev>
In-Reply-To: <598979@nixpkgs.nixlore.dev>
References: <598979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598979#issuecomment-7499016020
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598979`
Commit: `86f7d850bd69ccd598f740ba015588afec69e7f5`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- haskellPackages.hasktorch-zoo

  ❌ 4 packages failed to build:

- haskellPackages.libtorch-ffi
- haskellPackages.hasktorch
- haskellPackages.dataframe-hasktorch
- haskellPackages.ihaskell-dataframe

  ✅ 1 package built:

- libtorch-bin

---

haskellPackages.libtorch-ffi
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-76091-145124865/tmp.2LfU1b1WxE/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-76091-145124865/tmp.2LfU1b1WxE/Main.o )
Setup.hs:328:39: warning: [8;;https://errors.haskell.org/messages/GHC-63394GHC-633948;;] [-Wx-partial]
    In the use of ‘tail’
    (imported from Prelude, but defined in GHC.Internal.List):
    &quot;This is a partial function, it throws an error on empty lists. Replace it with &#x27;drop&#x27; 1, or use pattern matching or &#x27;GHC.Internal.Data.List.uncons&#x27; instead. Consider refactoring to use &quot;Data.List.NonEmpty&quot;.&quot;
    |
328 |           | otherwise = go (idx + 1) (tail str)
    |                                       ^^^^

[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/yidsghjlmavmy73ick12y4g2lh0zkg3g-libtorch-ffi-2.0.2.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/kv3l5yplii03q8pkq1y01xysqysxg50d-libtorch-ffi-2.0.2.0-doc/share/doc/libtorch-ffi-2.0.2.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-76091-145124865/tmp.2LfU1b1WxE/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-include-dirs=/nix/store/m0x8snwn5hhm0f99zf5hccfryzk9j3m9-libtorch-2.9.1-dev/include/torch/csrc/api/include --extra-lib-dirs=/nix/store/4s58f4jqkdf8c5s6vakk1lnxg1492i0b-ncurses-6.6/lib --extra-lib-dirs=/nix/store/iph502k79qc8hq899jvrh22wprkg0f5l-libffi-40/lib --extra-lib-dirs=/nix/store/lqvnlskh76m97xz81fz4mxh0ajcbhiqv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include --extra-lib-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/lib --extra-include-dirs=/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/v0jpq6l4fapiy0nf8lx4zhnn6lafkxfr-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/m0x8snwn5hhm0f99zf5hccfryzk9j3m9-libtorch-2.9.1-dev/include --extra-lib-dirs=/nix/store/7d7hjdhj03k9x4rbbdpq9phgm9d7hiqd-libtorch-2.9.1/lib --extra-lib-dirs=/nix/store/62yk8wzdhfvb20z7sv0n84yr1hd9qsyf-ghc-9.12.4.20261102/lib --extra-include-dirs=/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include --extra-lib-dirs=/nix/store/lqnh1sfjyf73yqkvjyy9r2d90czh9lz0-libresolv-96/lib --extra-include-dirs=/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/qqpxfpxbv1z6jriv32n94ran53yna37m-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/40sxri8zq0md9s6sgkjagfv0cb7zk901-libutil-73/lib
Using Parsec parser
libtorch not found in local cache, installing to /homeless-shelter/.cache/libtorch/2.9.1/macos-arm64/cpu
/homeless-shelter: createDirectory: permission denied (Read-only file system)</pre>

libtorch-ffi fails at configure, where its `Setup.hs` tries to download libtorch into the home directory (#598927 fixes that on haskell-updates); hasktorch, dataframe-hasktorch and ihaskell-dataframe depend on it.
