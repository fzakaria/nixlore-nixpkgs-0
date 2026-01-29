From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate12: add build options, add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 07:09:43 +0000
Message-ID: <460260.c3815883596@nixpkgs.nixlore.dev>
In-Reply-To: <460260@nixpkgs.nixlore.dev>
References: <460260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460260#issuecomment-3815883596
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460260`
Commit: [`28d56e920b11bd397823feb71ba13f34b9265009`](https://github.com/NixOS/nixpkgs/commit/28d56e920b11bd397823feb71ba13f34b9265009) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28d56e920b11bd397823feb71ba13f34b9265009..pull/460260/head))
Merge: [`670b49fb9b88676e69305ac764b434a99eca4292`](https://github.com/NixOS/nixpkgs/commit/670b49fb9b88676e69305ac764b434a99eca4292)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21468759063

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gate12

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gate12

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gate12

---

Error logs: `x86_64-darwin`

gate12
<pre>    /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang   -arch x86_64 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -fPIE -MD -MT CMakeFiles/cmTC_a1b59.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_a1b59.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_a1b59.dir/testCCompiler.c.o -c /nix/build/nix-37328-2095672151/source/build/CMakeFiles/CMakeScratch/TryCompile-zO1zOj/testCCompiler.c
    Linking C executable cmTC_a1b59
    /nix/store/1cyc0yckxw16x6mma6jbcp70c7nv8i8i-cmake-4.1.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_a1b59.dir/link.txt --verbose=1
    ld: library not found for -lX11
    clang: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang  -arch x86_64 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_a1b59.dir/testCCompiler.c.o -o cmTC_a1b59
    make[1]: *** [CMakeFiles/cmTC_a1b59.dir/build.make:103: cmTC_a1b59] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-37328-2095672151/source/build/CMakeFiles/CMakeScratch/TryCompile-zO1zOj&#x27;
    make: *** [Makefile:134: cmTC_a1b59/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:11 (project)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gate12

---

Error logs: `aarch64-darwin`

gate12
<pre>    /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang   -arch arm64 -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -fPIE -MD -MT CMakeFiles/cmTC_48175.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_48175.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_48175.dir/testCCompiler.c.o -c /nix/build/nix-10804-128895642/source/build/CMakeFiles/CMakeScratch/TryCompile-wJNHKy/testCCompiler.c
    Linking C executable cmTC_48175
    /nix/store/3m9pbzqgkm0zijfjjvksh8glz2r95dvi-cmake-4.1.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_48175.dir/link.txt --verbose=1
    ld: library not found for -lX11
    clang: error: linker command failed with exit code 1 (use -v to see invocation)
    /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang  -arch arm64 -isysroot /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_48175.dir/testCCompiler.c.o -o cmTC_48175
    make[1]: *** [CMakeFiles/cmTC_48175.dir/build.make:103: cmTC_48175] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-10804-128895642/source/build/CMakeFiles/CMakeScratch/TryCompile-wJNHKy&#x27;
    make: *** [Makefile:134: cmTC_48175/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:11 (project)

-- Configuring incomplete, errors occurred!</pre>
