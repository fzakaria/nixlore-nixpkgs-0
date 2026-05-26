From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Tue, 26 May 2026 08:09:19 +0000
Message-ID: <521906.c4541951270@nixpkgs.nixlore.dev>
In-Reply-To: <521906@nixpkgs.nixlore.dev>
References: <521906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521906#issuecomment-4541951270
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521906`
Commit: [`9672041e168ea7e431074220bb71920ddbe4106d`](https://github.com/NixOS/nixpkgs/commit/9672041e168ea7e431074220bb71920ddbe4106d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9672041e168ea7e431074220bb71920ddbe4106d..pull/521906/head))
Merge: [`e145c0a5a61a43b1c9525bf60201128922059080`](https://github.com/NixOS/nixpkgs/commit/e145c0a5a61a43b1c9525bf60201128922059080)

Logs: https://github.com/ap-1/nixpkgs-review-gha/actions/runs/26439825798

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
