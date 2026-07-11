From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Sat, 11 Jul 2026 17:30:36 +0000
Message-ID: <535029.c4948040270@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-4948040270
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535029`
Commit: `37a80003f3652d87ccb1438ec7bf20994de17b01`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deskflow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deskflow

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- deskflow

---

deskflow
<pre>-- Looking for sigwait
-- Looking for sigwait - found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/yqrii9gagc6pjgjvnwnix9vmvxvzbl48-vulkan-headers-1.4.350.0/include
CMake Error at cmake/Libraries.cmake:41 (message):
  Unable to locate the Qt Deploy Tool: &quot;macdeployqt&quot;
Call Stack (most recent call first):
  CMakeLists.txt:163 (configure_libs)

-- Configuring incomplete, errors occurred!</pre>
