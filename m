From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time12: add build options, add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 07:15:39 +0000
Message-ID: <460099.c3815902487@nixpkgs.nixlore.dev>
In-Reply-To: <460099@nixpkgs.nixlore.dev>
References: <460099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460099#issuecomment-3815902487
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460099`
Commit: [`aa76d818fed03287a6d14d270b1fbc0dfd6bf0cd`](https://github.com/NixOS/nixpkgs/commit/aa76d818fed03287a6d14d270b1fbc0dfd6bf0cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa76d818fed03287a6d14d270b1fbc0dfd6bf0cd..pull/460099/head))
Merge: [`f1091f685779a6569545f32a5aea3ee3e1f03c74`](https://github.com/NixOS/nixpkgs/commit/f1091f685779a6569545f32a5aea3ee3e1f03c74)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21468894147

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- time12

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- time12

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- time12

---

Error logs: `x86_64-darwin`

time12
<pre>    /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang   -arch x86_64 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -fPIE -MD -MT CMakeFiles/cmTC_3ab73.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_3ab73.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_3ab73.dir/testCCompiler.c.o -c /nix/build/nix-12925-542478887/source/build/CMakeFiles/CMakeScratch/TryCompile-a1IIyn/testCCompiler.c
    Linking C executable cmTC_3ab73
    /nix/store/1cyc0yckxw16x6mma6jbcp70c7nv8i8i-cmake-4.1.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_3ab73.dir/link.txt --verbose=1
    ld: library not found for -lX11
    clang: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang  -arch x86_64 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_3ab73.dir/testCCompiler.c.o -o cmTC_3ab73
    make[1]: *** [CMakeFiles/cmTC_3ab73.dir/build.make:103: cmTC_3ab73] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-12925-542478887/source/build/CMakeFiles/CMakeScratch/TryCompile-a1IIyn&#x27;
    make: *** [Makefile:134: cmTC_3ab73/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:11 (project)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- time12

---

Error logs: `aarch64-darwin`

time12
<pre>    /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang   -arch arm64 -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -fPIE -MD -MT CMakeFiles/cmTC_46112.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_46112.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_46112.dir/testCCompiler.c.o -c /nix/build/nix-6253-99078756/source/build/CMakeFiles/CMakeScratch/TryCompile-20bBRV/testCCompiler.c
    Linking C executable cmTC_46112
    /nix/store/3m9pbzqgkm0zijfjjvksh8glz2r95dvi-cmake-4.1.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_46112.dir/link.txt --verbose=1
    ld: library not found for -lX11
    clang: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang  -arch arm64 -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_46112.dir/testCCompiler.c.o -o cmTC_46112
    make[1]: *** [CMakeFiles/cmTC_46112.dir/build.make:103: cmTC_46112] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-6253-99078756/source/build/CMakeFiles/CMakeScratch/TryCompile-20bBRV&#x27;
    make: *** [Makefile:134: cmTC_46112/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:11 (project)

-- Configuring incomplete, errors occurred!</pre>
