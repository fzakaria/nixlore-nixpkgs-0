From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.servant-{auth-client,auth-docs,auth-server,swagger}: jailbreak
Date: Sun, 28 Jun 2026 21:58:56 +0000
Message-ID: <536456.c4827519523@nixpkgs.nixlore.dev>
In-Reply-To: <536456@nixpkgs.nixlore.dev>
References: <536456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536456#issuecomment-4827519523
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536456`
Commit: `d0e8fdd1bd2b8849ea326c8091bbcf6be432240d`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-api
- haskellPackages.hercules-ci-api-agent
- haskellPackages.hercules-ci-api-core
- haskellPackages.hercules-ci-cli
- haskellPackages.mcp
- hci
- hercules-ci-agent

  :white_check_mark: 12 packages built:

- cachix
- devenv
- haskellPackages.cachix
- haskellPackages.oauth2-server
- haskellPackages.openai-hs
- haskellPackages.openai-servant
- haskellPackages.servant-auth-client
- haskellPackages.servant-auth-docs
- haskellPackages.servant-auth-server
- haskellPackages.servant-auth-swagger
- haskellPackages.servant-swagger
- omnix

---

haskellPackages.mcp
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.nhruVi8OT8/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.nhruVi8OT8/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/pplp4hmwp0h1i5w8nqmqrsav1i200gnq-mcp-0.3.2.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/cbmc1z2f6n6jihsglqrm2nihvrl1zdx8-mcp-0.3.2.0-doc/share/doc/mcp-0.3.2.0 --with-gcc=gcc --package-db=/build/tmp.nhruVi8OT8/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/mxq1r9w2w2y9lsqb5fkcyb5xbbki1n57-ncurses-6.6/lib --extra-lib-dirs=/nix/store/chc8cxmnqxgnf4i0y89m292wm6290qsy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib --extra-lib-dirs=/nix/store/0zc8py7pvw9wbfyym6204ddam722w7rj-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/g87r0ymgwasv3m4m4n6yplaclnll9zfn-numactl-2.0.18/lib
Using Parsec parser
Configuring mcp-0.3.2.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hspec-wai &gt;=0.11 &amp;&amp; &lt;0.12, jose &gt;=0.10 &amp;&amp; &lt;0.12
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8b20:Distribution.Simple.Configure
</pre>
