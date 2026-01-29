From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filtr: add build options, add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 07:18:54 +0000
Message-ID: <460273.c3815917487@nixpkgs.nixlore.dev>
In-Reply-To: <460273@nixpkgs.nixlore.dev>
References: <460273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460273#issuecomment-3815917487
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460273`
Commit: [`e7e76aec6f22250f8897353a785171f7cd1fa324`](https://github.com/NixOS/nixpkgs/commit/e7e76aec6f22250f8897353a785171f7cd1fa324) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7e76aec6f22250f8897353a785171f7cd1fa324..pull/460273/head))
Merge: [`92ee8ea64035c36dac872ba528600a753e9c0abb`](https://github.com/NixOS/nixpkgs/commit/92ee8ea64035c36dac872ba528600a753e9c0abb)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21468977692

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- filtr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- filtr

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- filtr

---

Error logs: `x86_64-darwin`

filtr
<pre>    /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang   -arch x86_64 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -fPIE -MD -MT CMakeFiles/cmTC_20cbd.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_20cbd.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_20cbd.dir/testCCompiler.c.o -c /nix/build/nix-7489-3128967595/source/build/CMakeFiles/CMakeScratch/TryCompile-frgUYV/testCCompiler.c
    Linking C executable cmTC_20cbd
    /nix/store/1cyc0yckxw16x6mma6jbcp70c7nv8i8i-cmake-4.1.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_20cbd.dir/link.txt --verbose=1
    ld: library not found for -lX11
    clang: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang  -arch x86_64 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_20cbd.dir/testCCompiler.c.o -o cmTC_20cbd
    make[1]: *** [CMakeFiles/cmTC_20cbd.dir/build.make:103: cmTC_20cbd] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-7489-3128967595/source/build/CMakeFiles/CMakeScratch/TryCompile-frgUYV&#x27;
    make: *** [Makefile:134: cmTC_20cbd/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:9 (project)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- filtr

---

Error logs: `aarch64-darwin`

filtr
<pre>    /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang   -arch arm64 -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -fPIE -MD -MT CMakeFiles/cmTC_597b6.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_597b6.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_597b6.dir/testCCompiler.c.o -c /nix/build/nix-24089-1158895485/source/build/CMakeFiles/CMakeScratch/TryCompile-vC6zwt/testCCompiler.c
    Linking C executable cmTC_597b6
    /nix/store/3m9pbzqgkm0zijfjjvksh8glz2r95dvi-cmake-4.1.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_597b6.dir/link.txt --verbose=1
    ld: library not found for -lX11
    clang: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang  -arch arm64 -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_597b6.dir/testCCompiler.c.o -o cmTC_597b6
    make[1]: *** [CMakeFiles/cmTC_597b6.dir/build.make:103: cmTC_597b6] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-24089-1158895485/source/build/CMakeFiles/CMakeScratch/TryCompile-vC6zwt&#x27;
    make: *** [Makefile:134: cmTC_597b6/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:9 (project)

-- Configuring incomplete, errors occurred!</pre>
