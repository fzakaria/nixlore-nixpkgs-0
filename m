From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_0_3: do not break patches
Date: Wed, 22 Oct 2025 00:59:40 +0000
Message-ID: <454403.c3430069436@nixpkgs.nixlore.dev>
In-Reply-To: <454403@nixpkgs.nixlore.dev>
References: <454403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454403#issuecomment-3430069436
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454403`
Commit: [`3f9b779ba699bc044d351f3e56860fa027acc52a`](https://github.com/NixOS/nixpkgs/commit/3f9b779ba699bc044d351f3e56860fa027acc52a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f9b779ba699bc044d351f3e56860fa027acc52a..pull/454403/head))
Merge: [`539c28700df3d61837a4add9a566ff4e94bb968d`](https://github.com/NixOS/nixpkgs/commit/539c28700df3d61837a4add9a566ff4e94bb968d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18701760810

---
### `x86_64-linux`

  :x: 1 package failed to build:

- jami

  :white_check_mark: 2 packages built:

- webrtc-audio-processing_0_3
- webrtc-audio-processing_0_3.dev

---

Error logs: `x86_64-linux`

jami
<pre>-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include
-- Looking for Qt 6 in
-- Found a suitable Qt version 6.10.0
-- Found GCC version &gt;= 8.0: 14.3.0
-- Jami daemon headers are in /build/source/daemon/src/jami
-- Jami daemon library is at /nix/store/iffyaxn2c7b96wmm5k1p55rl6vh75w0h-jami-20251003.0/daemon/lib/libjami.so
-- VIDEO enabled
-- PLUGIN enabled
-- Compiling with qtwrapper enabled, Qt6 enabled.
-- Compiling with qtwrapper
Adding pluginmanager.cpp
CMake Error at src/libclient/CMakeLists.txt:479 (pkg_check_modules):
  Unknown CMake command &quot;pkg_check_modules&quot;.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- jami

  :white_check_mark: 2 packages built:

- webrtc-audio-processing_0_3
- webrtc-audio-processing_0_3.dev

---

Error logs: `aarch64-linux`

jami
<pre>-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/v0dmz23d6lnzwcrps1sky0q4f0vy6yph-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/rmla5m8m05qxj178awsj1y11wls7zl27-vulkan-headers-1.4.328.0/include
-- Looking for Qt 6 in
-- Found a suitable Qt version 6.10.0
-- Found GCC version &gt;= 8.0: 14.3.0
-- Jami daemon headers are in /build/source/daemon/src/jami
-- Jami daemon library is at /nix/store/277w16v958wm7b3p3pnh2dvb5dp1xyj2-jami-20251003.0/daemon/lib/libjami.so
-- VIDEO enabled
-- PLUGIN enabled
-- Compiling with qtwrapper enabled, Qt6 enabled.
-- Compiling with qtwrapper
Adding pluginmanager.cpp
CMake Error at src/libclient/CMakeLists.txt:479 (pkg_check_modules):
  Unknown CMake command &quot;pkg_check_modules&quot;.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- webrtc-audio-processing_0_3
- webrtc-audio-processing_0_3.dev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- webrtc-audio-processing_0_3
- webrtc-audio-processing_0_3.dev
