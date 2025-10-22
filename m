From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midivisualizer: 7.0 -> 7.2, mark as broken on darwin
Date: Wed, 22 Oct 2025 20:49:03 +0000
Message-ID: <454668.c3434159001@nixpkgs.nixlore.dev>
In-Reply-To: <454668@nixpkgs.nixlore.dev>
References: <454668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454668#issuecomment-3434159001
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454668`
Commit: [`4ba2b9e7191c94a4938bd6603de9a960da64668c`](https://github.com/NixOS/nixpkgs/commit/4ba2b9e7191c94a4938bd6603de9a960da64668c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ba2b9e7191c94a4938bd6603de9a960da64668c..pull/454668/head))
Merge: [`5a6c3b73a00eaa40d3e124ba487a9480b8f59747`](https://github.com/NixOS/nixpkgs/commit/5a6c3b73a00eaa40d3e124ba487a9480b8f59747)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18729234585

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- midivisualizer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- midivisualizer

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- midivisualizer

---

Error logs: `x86_64-darwin`

midivisualizer
<pre>    make[1]: Entering directory &#x27;/nix/build/nix-8749-1323374029/source/build/CMakeFiles/CMakeScratch/TryCompile-pHuQgd&#x27;
    Building C object CMakeFiles/cmTC_665f3.dir/testCCompiler.c.o
    /nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/clang   -arch  -isysroot /nix/store/4mn3pvf8ahm21qjdh4r2w1lf90gcv9yq-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.12 -MD -MT CMakeFiles/cmTC_665f3.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_665f3.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_665f3.dir/testCCompiler.c.o -c /nix/build/nix-8749-1323374029/source/build/CMakeFiles/CMakeScratch/TryCompile-pHuQgd/testCCompiler.c
    clang: error: invalid arch name &#x27;-arch -isysroot&#x27;
    clang: warning: /nix/store/4mn3pvf8ahm21qjdh4r2w1lf90gcv9yq-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
    clang: error: unsupported option &#x27;-fzero-call-used-regs=used-gpr&#x27; for target &#x27;unknown-apple-macosx10.12.0&#x27;
    make[1]: *** [CMakeFiles/cmTC_665f3.dir/build.make:82: CMakeFiles/cmTC_665f3.dir/testCCompiler.c.o] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-8749-1323374029/source/build/CMakeFiles/CMakeScratch/TryCompile-pHuQgd&#x27;
    make: *** [Makefile:134: cmTC_665f3/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:7 (project)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- midivisualizer

---

Error logs: `aarch64-darwin`

midivisualizer
<pre>    make[1]: Entering directory &#x27;/nix/build/nix-5117-2157051512/source/build/CMakeFiles/CMakeScratch/TryCompile-tDaUO6&#x27;
    Building C object CMakeFiles/cmTC_13c22.dir/testCCompiler.c.o
    /nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/clang   -arch  -isysroot /nix/store/ybygcq3s191f07bwgxbqpgqv0ak4h17k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.12 -MD -MT CMakeFiles/cmTC_13c22.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_13c22.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_13c22.dir/testCCompiler.c.o -c /nix/build/nix-5117-2157051512/source/build/CMakeFiles/CMakeScratch/TryCompile-tDaUO6/testCCompiler.c
    clang: error: invalid arch name &#x27;-arch -isysroot&#x27;
    clang: warning: /nix/store/ybygcq3s191f07bwgxbqpgqv0ak4h17k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
    clang: error: unsupported option &#x27;-fzero-call-used-regs=used-gpr&#x27; for target &#x27;unknown-apple-macosx10.12.0&#x27;
    make[1]: *** [CMakeFiles/cmTC_13c22.dir/build.make:82: CMakeFiles/cmTC_13c22.dir/testCCompiler.c.o] Error 1
    make[1]: Leaving directory &#x27;/nix/build/nix-5117-2157051512/source/build/CMakeFiles/CMakeScratch/TryCompile-tDaUO6&#x27;
    make: *** [Makefile:134: cmTC_13c22/fast] Error 2

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:7 (project)

-- Configuring incomplete, errors occurred!</pre>
