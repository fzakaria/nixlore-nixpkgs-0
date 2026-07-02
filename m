From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.*: compile a few test suites with threaded runtime
Date: Thu, 02 Jul 2026 07:06:45 +0000
Message-ID: <537144.c4863081086@nixpkgs.nixlore.dev>
In-Reply-To: <537144@nixpkgs.nixlore.dev>
References: <537144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537144#issuecomment-4863081086
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537144`
Commit: `b078be0041c0427845ca651453c83be7d0061f3b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- haskellPackages.yesod-bin

  :white_check_mark: 4 packages built:

- haskellPackages.hprox
- haskellPackages.http-reverse-proxy
- haskellPackages.jsaddle-warp
- haskellPackages.keter

---

haskellPackages.yesod-bin
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.Oh2OVdyGKW/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.lhs, /build/tmp.Oh2OVdyGKW/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/rwwpp78drg62a4p1dyfx6rzb2s8a8ir8-yesod-bin-1.6.2.4 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/dp4pnpvwadai41lc0lcv7vm1n8pingcr-yesod-bin-1.6.2.4-doc/share/doc/yesod-bin-1.6.2.4 --with-gcc=gcc --package-db=/build/tmp.Oh2OVdyGKW/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --extra-lib-dirs=/nix/store/mxq1r9w2w2y9lsqb5fkcyb5xbbki1n57-ncurses-6.6/lib --extra-lib-dirs=/nix/store/chc8cxmnqxgnf4i0y89m292wm6290qsy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib --extra-lib-dirs=/nix/store/0zc8py7pvw9wbfyym6204ddam722w7rj-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/g87r0ymgwasv3m4m4n6yplaclnll9zfn-numactl-2.0.18/lib
Using Parsec parser
Configuring yesod-bin-1.6.2.4...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    tar &gt;=0.4 &amp;&amp; &lt;0.7
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8b20:Distribution.Simple.Configure
</pre>
