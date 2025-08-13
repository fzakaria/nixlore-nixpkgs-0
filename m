From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Wed, 13 Aug 2025 10:30:01 +0000
Message-ID: <428369.c3183206717@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3183206717
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428369`

Logs: https://github.com/JacoMalan1/nixpkgs-review-gha/actions/runs/16933630217

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- supercell-wx
- tracy (tracy-wayland)
- tracy-glfw

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tracy (tracy-wayland)
- tracy-glfw

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tracy (tracy-glfw)

---

Error logs: `x86_64-darwin`

tracy
<pre>-- Check for working CXX compiler: /nix/store/qbf7hqhchdjwj4ikpxm42ld1cwpi44zh-clang-wrapper-19.1.7/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test COMPILER_SUPPORTS_MARCH_NATIVE
-- Performing Test COMPILER_SUPPORTS_MARCH_NATIVE - Success
-- Found PkgConfig: /nix/store/37gxv08h7bn7y58ziw5ni3bqzwfr04a1-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'capstone'
--   No package 'capstone' found
CMake Error at /nix/build/nix-build-tracy-glfw-0.12.2.drv-3982-782133205/source/cmake/CPM.cmake:791 (file):
  directory

    "/build/source/cpm_source_cache/capstone"

  creation failed (check permissions).
Call Stack (most recent call first):
  /nix/build/nix-build-tracy-glfw-0.12.2.drv-3982-782133205/source/cmake/vendor.cmake:24 (CPMAddPackage)
  CMakeLists.txt:17 (include)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tracy (tracy-glfw)

---

Error logs: `aarch64-darwin`

tracy
<pre>-- Check for working CXX compiler: /nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test COMPILER_SUPPORTS_MCPU_NATIVE
-- Performing Test COMPILER_SUPPORTS_MCPU_NATIVE - Success
-- Found PkgConfig: /nix/store/wj9343rwp0vx0cy4dpl89gavk4pdja55-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'capstone'
--   No package 'capstone' found
CMake Error at /nix/build/nix-build-tracy-glfw-0.12.2.drv-4035-4013182220/source/cmake/CPM.cmake:791 (file):
  directory

    "/build/source/cpm_source_cache/capstone"

  creation failed (check permissions).
Call Stack (most recent call first):
  /nix/build/nix-build-tracy-glfw-0.12.2.drv-4035-4013182220/source/cmake/vendor.cmake:24 (CPMAddPackage)
  CMakeLists.txt:17 (include)

-- Configuring incomplete, errors occurred!</pre>
