From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmy-lua-code-style: fix build with gcc 15 (on Linux)
Date: Wed, 20 May 2026 15:17:13 +0000
Message-ID: <522266.c4499839037@nixpkgs.nixlore.dev>
In-Reply-To: <522266@nixpkgs.nixlore.dev>
References: <522266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522266#issuecomment-4499839037
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522266`
Commit: [`c9d1090fc0e0a9fa76c7dc95fb4f4a6709664355`](https://github.com/NixOS/nixpkgs/commit/c9d1090fc0e0a9fa76c7dc95fb4f4a6709664355) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9d1090fc0e0a9fa76c7dc95fb4f4a6709664355..pull/522266/head))
Merge: [`bccda74f400efe1a94e3726081d44abd73559c17`](https://github.com/NixOS/nixpkgs/commit/bccda74f400efe1a94e3726081d44abd73559c17)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26171557991

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- emmy-lua-code-style

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- emmy-lua-code-style

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- emmy-lua-code-style

---

Error logs: `x86_64-darwin`

emmy-lua-code-style
<pre>    Run Build Command(s): /nix/store/1snxq7cpvwi76i8k59daafd4arga57s6-cmake-4.1.2/bin/cmake -E env VERBOSE=1 /nix/store/60y2hs45l18g56ykw9789b5vhhi2ls5q-gnumake-4.4.1/bin/make -f Makefile cmTC_e6003/fast
    /nix/store/60y2hs45l18g56ykw9789b5vhhi2ls5q-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_e6003.dir/build.make CMakeFiles/cmTC_e6003.dir/build
    make[1]: Entering directory &#x27;/nix/build/nix-18892-301671564/source/build/CMakeFiles/CMakeScratch/TryCompile-RskZ0f&#x27;
    Building CXX object CMakeFiles/cmTC_e6003.dir/testCXXCompiler.cxx.o
    /nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8/bin/clang++   -arch x86_64 -o CMakeFiles/cmTC_e6003.dir/testCXXCompiler.cxx.o -c /nix/build/nix-18892-301671564/source/build/CMakeFiles/CMakeScratch/TryCompile-RskZ0f/testCXXCompiler.cxx
    error: invalid argument &#x27;-std=gnu17&#x27; not allowed with &#x27;C++&#x27;
    make[1]: *** [CMakeFiles/cmTC_e6003.dir/build.make:81: CMakeFiles/cmTC_e6003.dir/testCXXCompiler.cxx.o] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-18892-301671564/source/build/CMakeFiles/CMakeScratch/TryCompile-RskZ0f&#x27;
    make: *** [Makefile:134: cmTC_e6003/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- emmy-lua-code-style

---

Error logs: `aarch64-darwin`

emmy-lua-code-style
<pre>    Run Build Command(s): /nix/store/gvabsb4yqb5xsqzqph54rijnn4zpihnp-cmake-4.1.2/bin/cmake -E env VERBOSE=1 /nix/store/8wwiw8pwyhrkzyq28hqzxfl4z84lks81-gnumake-4.4.1/bin/make -f Makefile cmTC_cc7ec/fast
    /nix/store/8wwiw8pwyhrkzyq28hqzxfl4z84lks81-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_cc7ec.dir/build.make CMakeFiles/cmTC_cc7ec.dir/build
    make[1]: Entering directory &#x27;/nix/build/nix-5746-1588307500/source/build/CMakeFiles/CMakeScratch/TryCompile-WRdKom&#x27;
    Building CXX object CMakeFiles/cmTC_cc7ec.dir/testCXXCompiler.cxx.o
    /nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/clang++   -arch arm64 -o CMakeFiles/cmTC_cc7ec.dir/testCXXCompiler.cxx.o -c /nix/build/nix-5746-1588307500/source/build/CMakeFiles/CMakeScratch/TryCompile-WRdKom/testCXXCompiler.cxx
    error: invalid argument &#x27;-std=gnu17&#x27; not allowed with &#x27;C++&#x27;
    make[1]: *** [CMakeFiles/cmTC_cc7ec.dir/build.make:81: CMakeFiles/cmTC_cc7ec.dir/testCXXCompiler.cxx.o] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-5746-1588307500/source/build/CMakeFiles/CMakeScratch/TryCompile-WRdKom&#x27;
    make: *** [Makefile:134: cmTC_cc7ec/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)

-- Configuring incomplete, errors occurred!</pre>
