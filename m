From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mklittlefs: init at 4.1.0
Date: Fri, 28 Nov 2025 10:15:58 +0000
Message-ID: <450086.c3588698214@nixpkgs.nixlore.dev>
In-Reply-To: <450086@nixpkgs.nixlore.dev>
References: <450086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450086#issuecomment-3588698214
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450086`
Commit: [`c017a6deb15b511196c6000b73561914b6fceb46`](https://github.com/NixOS/nixpkgs/commit/c017a6deb15b511196c6000b73561914b6fceb46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c017a6deb15b511196c6000b73561914b6fceb46..pull/450086/head))
Merge: [`bdee485c2ee16282749b0b2a2b2669da8f0a6687`](https://github.com/NixOS/nixpkgs/commit/bdee485c2ee16282749b0b2a2b2669da8f0a6687)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/19760520840

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mklittlefs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mklittlefs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mklittlefs

---

Error logs: `x86_64-darwin`

mklittlefs
<pre>patching script interpreter paths in tests/test_create
tests/test_create: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/lbkni2ik42yc5hic017z8r6h5gn1gy04-bash-5.3p3/bin/bash&quot;
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/lbkni2ik42yc5hic017z8r6h5gn1gy04-bash-5.3p3/bin/bash BUILD_CONFIG_NAME=-nixos CPPFLAGS=-DLFS_NAME_MAX=255 -Wno-error=vla-cxx-extension
clang++ -std=gnu++11 -Os -Wall -Wextra -Werror   -Itclap -Iinclude -Ilittlefs -I. -D VERSION=\&quot;4.1.0\&quot; -D LITTLEFS_VERSION=\&quot;2.11.1\&quot; -D BUILD_CONFIG=\&quot;-DLFS_NAME_MAX=255\&quot; -D BUILD_CONFIG_NAME=\&quot;-nixos\&quot; -D __NO_INLINE__ -D LFS_NAME_MAX=255 -DLFS_NAME_MAX=255  -c -o main.o main.cpp
clang -std=gnu99 -Os -Wall -Wextra -Werror   -Itclap -Iinclude -Ilittlefs -I. -D VERSION=\&quot;4.1.0\&quot; -D LITTLEFS_VERSION=\&quot;2.11.1\&quot; -D BUILD_CONFIG=\&quot;-DLFS_NAME_MAX=255\&quot; -D BUILD_CONFIG_NAME=\&quot;-nixos\&quot; -D __NO_INLINE__ -D LFS_NAME_MAX=255 -DLFS_NAME_MAX=255  -c -o littlefs/lfs.o littlefs/lfs.c
clang -std=gnu99 -Os -Wall -Wextra -Werror   -Itclap -Iinclude -Ilittlefs -I. -D VERSION=\&quot;4.1.0\&quot; -D LITTLEFS_VERSION=\&quot;2.11.1\&quot; -D BUILD_CONFIG=\&quot;-DLFS_NAME_MAX=255\&quot; -D BUILD_CONFIG_NAME=\&quot;-nixos\&quot; -D __NO_INLINE__ -D LFS_NAME_MAX=255 -DLFS_NAME_MAX=255  -c -o littlefs/lfs_util.o littlefs/lfs_util.c
main.cpp:531:20: error: variable length arrays in C++ are a Clang extension [-Werror,-Wvla-cxx-extension]
  531 |     uint8_t buffer[littlefsFile-&gt;size];
      |                    ^~~~~~~~~~~~~~~~~~
main.cpp:531:20: note: function parameter &#x27;littlefsFile&#x27; with unknown value cannot be used in a constant expression
main.cpp:530:47: note: declared here
  530 | bool unpackFile(const char *lfsDir, lfs_info *littlefsFile, const char *destPath) {
      |                                               ^
1 error generated.
make: *** [&lt;builtin&gt;: main.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mklittlefs

---

Error logs: `aarch64-darwin`

mklittlefs
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash BUILD_CONFIG_NAME=-nixos CPPFLAGS=-DLFS_NAME_MAX=255 -Wno-error=vla-cxx-extension
clang++ -std=gnu++11 -Os -Wall -Wextra -Werror   -Itclap -Iinclude -Ilittlefs -I. -D VERSION=\&quot;4.1.0\&quot; -D LITTLEFS_VERSION=\&quot;2.11.1\&quot; -D BUILD_CONFIG=\&quot;-DLFS_NAME_MAX=255\&quot; -D BUILD_CONFIG_NAME=\&quot;-nixos\&quot; -D __NO_INLINE__ -D LFS_NAME_MAX=255 -DLFS_NAME_MAX=255  -c -o main.o main.cpp
clang -std=gnu99 -Os -Wall -Wextra -Werror   -Itclap -Iinclude -Ilittlefs -I. -D VERSION=\&quot;4.1.0\&quot; -D LITTLEFS_VERSION=\&quot;2.11.1\&quot; -D BUILD_CONFIG=\&quot;-DLFS_NAME_MAX=255\&quot; -D BUILD_CONFIG_NAME=\&quot;-nixos\&quot; -D __NO_INLINE__ -D LFS_NAME_MAX=255 -DLFS_NAME_MAX=255  -c -o littlefs/lfs.o littlefs/lfs.c
clang -std=gnu99 -Os -Wall -Wextra -Werror   -Itclap -Iinclude -Ilittlefs -I. -D VERSION=\&quot;4.1.0\&quot; -D LITTLEFS_VERSION=\&quot;2.11.1\&quot; -D BUILD_CONFIG=\&quot;-DLFS_NAME_MAX=255\&quot; -D BUILD_CONFIG_NAME=\&quot;-nixos\&quot; -D __NO_INLINE__ -D LFS_NAME_MAX=255 -DLFS_NAME_MAX=255  -c -o littlefs/lfs_util.o littlefs/lfs_util.c
main.cpp:531:20: error: variable length arrays in C++ are a Clang extension [-Werror,-Wvla-cxx-extension]
  531 |     uint8_t buffer[littlefsFile-&gt;size];
      |                    ^~~~~~~~~~~~~~~~~~
main.cpp:531:20: note: function parameter &#x27;littlefsFile&#x27; with unknown value cannot be used in a constant expression
main.cpp:530:47: note: declared here
  530 | bool unpackFile(const char *lfsDir, lfs_info *littlefsFile, const char *destPath) {
      |                                               ^
1 error generated.
make: *** [&lt;builtin&gt;: main.o] Error 1</pre>
