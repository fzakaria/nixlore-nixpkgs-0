From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Thu, 04 Dec 2025 14:29:39 +0000
Message-ID: <428369.c3612533395@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3612533395
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428369`
Commit: `2e38aa1b3e3b78ff2369fed02ac7bb880c4b3920`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- supercell-wx
- tracy (tracy-wayland)
- tracy-glfw

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- supercell-wx
- tracy (tracy-wayland)
- tracy-glfw

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- tracy (tracy-glfw)

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tracy (tracy-glfw)

---

Error logs: `x86_64-darwin`

tracy
<pre>-- Check for working CXX compiler: /nix/store/fvj17s7clsf2n4rhyq0qqcrqhzybdqrz-clang-wrapper-21.1.2/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test COMPILER_SUPPORTS_MARCH_NATIVE
-- Performing Test COMPILER_SUPPORTS_MARCH_NATIVE - Success
-- Found PkgConfig: /nix/store/vknadizq0q5kffvx6y4379p9gdry9zq3-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;capstone&#x27;
--   No package &#x27;capstone&#x27; found
CMake Error at /nix/var/nix/builds/nix-16086-1426119961/source/cmake/CPM.cmake:789 (file):
  directory

    &quot;/build/source/cpm_source_cache/capstone&quot;

  creation failed (check permissions).
Call Stack (most recent call first):
  /nix/var/nix/builds/nix-16086-1426119961/source/cmake/vendor.cmake:24 (CPMAddPackage)
  CMakeLists.txt:17 (include)

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-darwin`

tracy
<pre>-- Check for working CXX compiler: /nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test COMPILER_SUPPORTS_MCPU_NATIVE
-- Performing Test COMPILER_SUPPORTS_MCPU_NATIVE - Success
-- Found PkgConfig: /nix/store/hygaaqwk9ylklp0ybwppqhw75nz8ya41-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;capstone&#x27;
--   No package &#x27;capstone&#x27; found
CMake Error at /nix/var/nix/builds/nix-22893-2940743243/source/cmake/CPM.cmake:789 (file):
  directory

    &quot;/build/source/cpm_source_cache/capstone&quot;

  creation failed (check permissions).
Call Stack (most recent call first):
  /nix/var/nix/builds/nix-22893-2940743243/source/cmake/vendor.cmake:24 (CPMAddPackage)
  CMakeLists.txt:17 (include)

-- Configuring incomplete, errors occurred!</pre>
