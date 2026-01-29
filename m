From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reevr: add build options, add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 07:15:28 +0000
Message-ID: <460283.c3815901654@nixpkgs.nixlore.dev>
In-Reply-To: <460283@nixpkgs.nixlore.dev>
References: <460283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460283#issuecomment-3815901654
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460283`
Commit: [`8498b9cfcdbc6c00877695ce69fc21545cb8849f`](https://github.com/NixOS/nixpkgs/commit/8498b9cfcdbc6c00877695ce69fc21545cb8849f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8498b9cfcdbc6c00877695ce69fc21545cb8849f..pull/460283/head))
Merge: [`a845bced55d98fae24edc04bb7f27f1c98dfcf5f`](https://github.com/NixOS/nixpkgs/commit/a845bced55d98fae24edc04bb7f27f1c98dfcf5f)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21468880103

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reevr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reevr

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reevr

---

Error logs: `x86_64-darwin`

reevr
<pre>    /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang   -arch x86_64 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -fPIE -MD -MT CMakeFiles/cmTC_bf533.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_bf533.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_bf533.dir/testCCompiler.c.o -c /nix/build/nix-20315-1161583780/source/build/CMakeFiles/CMakeScratch/TryCompile-h6qzcw/testCCompiler.c
    Linking C executable cmTC_bf533
    /nix/store/1cyc0yckxw16x6mma6jbcp70c7nv8i8i-cmake-4.1.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_bf533.dir/link.txt --verbose=1
    ld: library not found for -lX11
    clang: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang  -arch x86_64 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_bf533.dir/testCCompiler.c.o -o cmTC_bf533
    make[1]: *** [CMakeFiles/cmTC_bf533.dir/build.make:103: cmTC_bf533] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-20315-1161583780/source/build/CMakeFiles/CMakeScratch/TryCompile-h6qzcw&#x27;
    make: *** [Makefile:134: cmTC_bf533/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:11 (project)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reevr

---

Error logs: `aarch64-darwin`

reevr
<pre>    /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang   -arch arm64 -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -fPIE -MD -MT CMakeFiles/cmTC_8114d.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_8114d.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_8114d.dir/testCCompiler.c.o -c /nix/build/nix-5611-1585495173/source/build/CMakeFiles/CMakeScratch/TryCompile-azvO5m/testCCompiler.c
    Linking C executable cmTC_8114d
    /nix/store/3m9pbzqgkm0zijfjjvksh8glz2r95dvi-cmake-4.1.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_8114d.dir/link.txt --verbose=1
    ld: library not found for -lX11
    clang: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang  -arch arm64 -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_8114d.dir/testCCompiler.c.o -o cmTC_8114d
    make[1]: *** [CMakeFiles/cmTC_8114d.dir/build.make:103: cmTC_8114d] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-5611-1585495173/source/build/CMakeFiles/CMakeScratch/TryCompile-azvO5m&#x27;
    make: *** [Makefile:134: cmTC_8114d/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:11 (project)

-- Configuring incomplete, errors occurred!</pre>
