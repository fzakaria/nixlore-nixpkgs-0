From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pandoc_3.7.0.2_=E2=86=92_3.11?=
Date: Tue, 03 Mar 2026 20:08:54 +0000
Message-ID: <461018.c3993261631@nixpkgs.nixlore.dev>
In-Reply-To: <461018@nixpkgs.nixlore.dev>
References: <461018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461018#issuecomment-3993261631
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build log if anyone has an idea how to fix it:
```
Running phase: setupCompilerEnvironmentPhase
Build with /nix/store/xva1k28a3vq0lkzf9f6q43krfq1lnmgr-ghc-9.10.3.
Running phase: unpackPhase
unpacking source archive /nix/store/qbazdi6d50d5m5d0dmyp4skbfr00jgq6-pandoc-3.9.tar.gz
source root is pandoc-3.9
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "pandoc-3.9/xml-light/Text/Pandoc/XML/Light/Types.hs"
Running phase: patchPhase
Running phase: compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.Sl9ij1WKHf/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.Sl9ij1WKHf/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
configureFlags: --verbose --prefix=/nix/store/zjlq7v8y6jg1sp97rsmjragmgikz9bly-pandoc-3.9 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --datadir=/nix/store/aky8052jifdrjsq4v6zb0zwr4wsqsvmm-pandoc-3.9-data/share/ghc-9.10.3 --with-gcc=gcc --package-db=/build/tmp.Sl9ij1WKHf/package.conf.d --ghc-option=-j6 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping -f-trypandoc --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
Using Parsec parser
Configuring pandoc-3.9...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    citeproc >=0.13 && <0.14,
    texmath >=0.13.1 && <0.14,
    typst >=0.9 && <0.10
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
```
