From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeciv21: init at 3.2-dev.4
Date: Mon, 02 Nov 2026 18:49:32 +0000
Message-ID: <542738.c6585443085@nixpkgs.nixlore.dev>
In-Reply-To: <542738@nixpkgs.nixlore.dev>
References: <542738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542738#issuecomment-6585443085
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542738`
Commit: `65ceab9b7499ee34608e442dea3bc4afae8188e5`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- freeciv21

---

freeciv21
<pre>-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/wwfxbskbriy9w5cyabx4z2sdak6n6jvs-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/wj32fr9qda2anncv77ah46vxkhdz22qv-vulkan-headers-1.4.363.0/include
-- Found Readline: /nix/store/j9436i4mh2hlhnlqlk59fq5dc2sprs4i-readline-8.3p3/lib/libreadline.so
-- Looking for rl_completion_suppress_append
-- Looking for rl_completion_suppress_append - not found
-- Found Intl: built in to C library
CMake Error at cmake/GettextTranslate.cmake:84 (message):
  Could not find xgettext
Call Stack (most recent call first):
  cmake/GettextTranslate.cmake:91 (REQUIRE_BINARY)
  cmake/FreecivDependencies.cmake:46 (include)
  CMakeLists.txt:83 (include)

-- Configuring incomplete, errors occurred!</pre>
