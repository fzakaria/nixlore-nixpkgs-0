From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Thu, 21 May 2026 22:14:26 +0000
Message-ID: <522799.c4513199550@nixpkgs.nixlore.dev>
In-Reply-To: <522799@nixpkgs.nixlore.dev>
References: <522799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522799#issuecomment-4513199550
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522799`
Commit: [`7ed2698c9d2f7999c4fef9db8bf2630730e08666`](https://github.com/NixOS/nixpkgs/commit/7ed2698c9d2f7999c4fef9db8bf2630730e08666) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ed2698c9d2f7999c4fef9db8bf2630730e08666..pull/522799/head))
Merge: [`e151589d8bbffcaa03e595df3cc3a8bdce837874`](https://github.com/NixOS/nixpkgs/commit/e151589d8bbffcaa03e595df3cc3a8bdce837874)

Logs: https://github.com/ap-1/nixpkgs-review-gha/actions/runs/26255672679

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sunshine

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sunshine

---

sunshine
<pre>[ 92%] Building CXX object CMakeFiles/sunshine.dir/src/platform/linux/audio.cpp.o
[ 94%] Building CXX object CMakeFiles/sunshine.dir/src/nvenc/nvenc_base.cpp.o
[ 94%] Building CXX object CMakeFiles/sunshine.dir/src/nvenc/nvenc_d3d11.cpp.o
[ 96%] Building CXX object CMakeFiles/sunshine.dir/src/nvenc/nvenc_d3d11_native.cpp.o
[ 96%] Building CXX object CMakeFiles/sunshine.dir/src/nvenc/nvenc_d3d11_on_cuda.cpp.o
[ 98%] Building CXX object CMakeFiles/sunshine.dir/src/nvenc/nvenc_utils.cpp.o
[100%] Linking CXX executable sunshine
/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld.bfd: /nix/store/3y9fnrl2gyk3i1yzld088fqh5gcga7yq-sunshine-ffmpeg-binaries-v2026.516.30821/lib/libavcodec.a(allcodecs.o): Relocations in generic ELF (EM: 62)
/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld.bfd: /nix/store/3y9fnrl2gyk3i1yzld088fqh5gcga7yq-sunshine-ffmpeg-binaries-v2026.516.30821/lib/libavcodec.a(allcodecs.o): Relocations in generic ELF (EM: 62)
/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld.bfd: /nix/store/3y9fnrl2gyk3i1yzld088fqh5gcga7yq-sunshine-ffmpeg-binaries-v2026.516.30821/lib/libavcodec.a(allcodecs.o): Relocations in generic ELF (EM: 62)
/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld.bfd: /nix/store/3y9fnrl2gyk3i1yzld088fqh5gcga7yq-sunshine-ffmpeg-binaries-v2026.516.30821/lib/libavcodec.a(allcodecs.o): Relocations in generic ELF (EM: 62)
/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld.bfd: /nix/store/3y9fnrl2gyk3i1yzld088fqh5gcga7yq-sunshine-ffmpeg-binaries-v2026.516.30821/lib/libavcodec.a(allcodecs.o): Relocations in generic ELF (EM: 62)
/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld.bfd: /nix/store/3y9fnrl2gyk3i1yzld088fqh5gcga7yq-sunshine-ffmpeg-binaries-v2026.516.30821/lib/libavcodec.a(allcodecs.o): Relocations in generic ELF (EM: 62)
/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld.bfd: /nix/store/3y9fnrl2gyk3i1yzld088fqh5gcga7yq-sunshine-ffmpeg-binaries-v2026.516.30821/lib/libavcodec.a(allcodecs.o): Relocations in generic ELF (EM: 62)
/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld.bfd: /nix/store/3y9fnrl2gyk3i1yzld088fqh5gcga7yq-sunshine-ffmpeg-binaries-v2026.516.30821/lib/libavcodec.a: error adding symbols: file in wrong format
collect2: error: ld returned 1 exit status
make[3]: *** [CMakeFiles/sunshine.dir/build.make:1047: sunshine] Error 1
make[2]: *** [CMakeFiles/Makefile2:445: CMakeFiles/sunshine.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:452: CMakeFiles/sunshine.dir/rule] Error 2
make: *** [Makefile:229: sunshine] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sunshine

---

sunshine
<pre>-- Check size of PQOS_FLOWID - failed
CMake Warning at third-party/libdisplaydevice/src/CMakeLists.txt:10 (message):
  MacOS is not supported yet.

-- Found PkgConfig: /nix/store/8cs8a12z75g9lnpch92y1f7bb9kqmgrz-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libcurl&#x27;
--   Found libcurl, version 8.20.0
-- Checking for module &#x27;miniupnpc&#x27;
--   Found miniupnpc, version 2.3.3
-- Using FFmpeg from latest build-deps release
-- Downloading FFmpeg binaries from https://github.com/LizardByte/build-deps/releases/latest/download/Darwin-x86_64-ffmpeg.tar.gz
CMake Error at cmake/dependencies/ffmpeg.cmake:95 (message):
  Failed to download FFmpeg binaries: &quot;Could not resolve hostname&quot;
Call Stack (most recent call first):
  cmake/dependencies/common.cmake:33 (include)
  CMakeLists.txt:68 (include)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sunshine

---

sunshine
<pre>-- Check size of PQOS_FLOWID - failed
CMake Warning at third-party/libdisplaydevice/src/CMakeLists.txt:10 (message):
  MacOS is not supported yet.

-- Found PkgConfig: /nix/store/lzrwr375jqhhbca116kja96xf1md83l8-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libcurl&#x27;
--   Found libcurl, version 8.20.0
-- Checking for module &#x27;miniupnpc&#x27;
--   Found miniupnpc, version 2.3.3
-- Using FFmpeg from latest build-deps release
-- Downloading FFmpeg binaries from https://github.com/LizardByte/build-deps/releases/latest/download/Darwin-arm64-ffmpeg.tar.gz
CMake Error at cmake/dependencies/ffmpeg.cmake:95 (message):
  Failed to download FFmpeg binaries: &quot;Could not resolve hostname&quot;
Call Stack (most recent call first):
  cmake/dependencies/common.cmake:33 (include)
  CMakeLists.txt:68 (include)

-- Configuring incomplete, errors occurred!</pre>
