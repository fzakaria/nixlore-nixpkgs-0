From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keystone: fix build with cmake 4 & gcc15
Date: Thu, 09 Oct 2025 13:13:23 +0000
Message-ID: <450265.c3385819408@nixpkgs.nixlore.dev>
In-Reply-To: <450265@nixpkgs.nixlore.dev>
References: <450265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450265#issuecomment-3385819408
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450265`
Commit: [`0b1b0f2e9d5c7af9032d5626dc1cca2b95eb11f2`](https://github.com/NixOS/nixpkgs/commit/0b1b0f2e9d5c7af9032d5626dc1cca2b95eb11f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b1b0f2e9d5c7af9032d5626dc1cca2b95eb11f2..pull/450265/head))
Merge: [`6a833fc1a029a6f2646386b9eb2432cbf2ee2a53`](https://github.com/NixOS/nixpkgs/commit/6a833fc1a029a6f2646386b9eb2432cbf2ee2a53)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18376922479

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- clps2c-compiler
- edl
- edl.dist
- gef
- haskellPackages.heystone
- haskellPackages.heystone.doc
- keystone
- python312Packages.keystone-engine
- python312Packages.keystone-engine.dist
- python313Packages.keystone-engine
- python313Packages.keystone-engine.dist

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- clps2c-compiler
- edl
- edl.dist
- gef
- haskellPackages.heystone
- haskellPackages.heystone.doc
- keystone
- python312Packages.keystone-engine
- python312Packages.keystone-engine.dist
- python313Packages.keystone-engine
- python313Packages.keystone-engine.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- clps2c-compiler
- gef
- haskellPackages.heystone
- haskellPackages.heystone.doc
- python313Packages.keystone-engine
- python313Packages.keystone-engine.dist

  :white_check_mark: 3 packages built:

- keystone
- python312Packages.keystone-engine
- python312Packages.keystone-engine.dist

---

Error logs: `x86_64-darwin`

haskellPackages.heystone
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;setupCompilerEnvironmentPhase&quot; }
Build with /nix/store/j02vrdkdm50c434abghb69vayndm6s13-ghc-9.10.3.
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/nhpzc87a81mj6k32kqzw613rz0av2fb2-heystone-0.1.0.tar.gz
source root is heystone-0.1.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;heystone-0.1.0/src/Heystone/Internal/Util.hs&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Run jailbreak-cabal to lift version restrictions on build inputs.
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/nix/build/nix-23433-2732406384/tmp.dk0ULPaxhb/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/build/nix-23433-2732406384/tmp.dk0ULPaxhb/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/y23psgygvjz0mj2skbz30qhqr7v39aa0-heystone-0.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/848gfjd51gnh42y7pw6qsrmda4zc62b5-heystone-0.1.0-doc/share/doc/heystone-0.1.0 --with-gcc=clang --package-db=/nix/build/nix-23433-2732406384/tmp.dk0ULPaxhb/package.conf.d --ghc-option=-j3 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5x83y6qzlmgwiii8hga5522df4ibjzvi-ncurses-6.5/lib --extra-lib-dirs=/nix/store/0xsp4slb5x1g35pnypvzyff9h5672jbr-libffi-39/lib --extra-lib-dirs=/nix/store/w2f81k7jvsr7l8vzgynfxi7b0mgcd7pn-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/9digjvqvhpnkhg8bc1d7k86g8bqymp2p-libiconv-109/lib --extra-include-dirs=/nix/store/b4fhdw54iry97k2cx758xmmjmawmwbhv-libcxx-19.1.2+apple-sdk-15.5/include --extra-lib-dirs=/nix/store/b4fhdw54iry97k2cx758xmmjmawmwbhv-libcxx-19.1.2+apple-sdk-15.5/lib --extra-include-dirs=/nix/store/r844100ks1fbdp29xddn55qjbxqfj766-compiler-rt-libc-21.1.1-dev/include --extra-lib-dirs=/nix/store/mm1vjj1v01rd3jx54c9l8f3glnji0yrg-compiler-rt-libc-21.1.1/lib --extra-include-dirs=/nix/store/c4y02k63m09957mlf1a5jkmzx8y691fz-keystone-0.9.2/include --extra-lib-dirs=/nix/store/c4y02k63m09957mlf1a5jkmzx8y691fz-keystone-0.9.2/lib --extra-include-dirs=/nix/store/c1m5b901gfsqv907szn6h3yw4b5al4gv-libiconv-109-dev/include --extra-lib-dirs=/nix/store/9digjvqvhpnkhg8bc1d7k86g8bqymp2p-libiconv-109/lib --extra-include-dirs=/nix/store/p9wfgkrqiy1bshd6rh1llh0j4km64v9s-libresolv-83-dev/include --extra-lib-dirs=/nix/store/b8cny9ng6himysxgzs78gy0mf7gj8jgr-libresolv-83/lib --extra-include-dirs=/nix/store/i0jjki1ml5hjkhvy6fmgkh8w1zzdfj35-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/0lchn4clfvilgh16pfr3wzdnahfq1sfl-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s96w2qxif339rlcfdpsb4d2arrg1zk12-libutil-72/lib --extra-include-dirs=/nix/store/g3x8a95js4r78a2wi8djab19piy1ndci-cups-headers-2.4.14/include --extra-lib-dirs=/nix/store/dc5nw6xfzaj5m8mlgrd94wqfzkwz6jch-Csu-88/lib
Using Parsec parser
Configuring heystone-0.1.0...</pre>

python313Packages.keystone-engine
<pre>adding &#x27;keystone_engine-0.9.2.dist-info/WHEEL&#x27;
adding &#x27;keystone_engine-0.9.2.dist-info/top_level.txt&#x27;
adding &#x27;keystone_engine-0.9.2.dist-info/zip-safe&#x27;
adding &#x27;keystone_engine-0.9.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing pypaInstallPhase
Successfully installed keystone_engine-0.9.2-py2.py3-none-macosx_11_3_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonOutputDistPhase&quot; }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-23433-2732406386/ in /nix/store/ib8s3ka4dfigpxxxb19l9q4ar5p622l3-python3.13-keystone-engine-0.9.2...
patching script interpreter paths in /nix/store/ib8s3ka4dfigpxxxb19l9q4ar5p622l3-python3.13-keystone-engine-0.9.2
stripping (with command strip and flags -S) in  /nix/store/ib8s3ka4dfigpxxxb19l9q4ar5p622l3-python3.13-keystone-engine-0.9.2/lib</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- clps2c-compiler
- gef
- haskellPackages.heystone
- haskellPackages.heystone.doc
- keystone
- python312Packages.keystone-engine
- python312Packages.keystone-engine.dist
- python313Packages.keystone-engine
- python313Packages.keystone-engine.dist

---

Error logs: `aarch64-darwin`

keystone
<pre>-- Looking for mktemp - found
-- Looking for closedir
-- Looking for closedir - found
-- Looking for opendir
-- Looking for opendir - found
-- Looking for readdir
-- Looking for readdir - found
-- Looking for getcwd
-- Looking for getcwd - found
-- Looking for gettimeofday
-- Looking for gettimeofday - found
-- Looking for getrlimit
-- Looking for getrlimit - found
-- Looking for posix_spawn
-- Looking for posix_spawn - found
-- Looking for pread
-- Looking for pread - found
-- Looking for realpath
-- Looking for realpath - found
-- Looking for sbrk</pre>
