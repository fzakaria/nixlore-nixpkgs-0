From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfslicer: fix build with cmake4
Date: Sun, 19 Oct 2025 00:26:16 +0000
Message-ID: <453370.c3419091787@nixpkgs.nixlore.dev>
In-Reply-To: <453370@nixpkgs.nixlore.dev>
References: <453370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453370#issuecomment-3419091787
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453370`
Commit: [`b48f60307545e6e888769827cd6b1381508ec1e2`](https://github.com/NixOS/nixpkgs/commit/b48f60307545e6e888769827cd6b1381508ec1e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b48f60307545e6e888769827cd6b1381508ec1e2..pull/453370/head))
Merge: [`37e1ea69c95ba286803985e8268e2ad1531f9436`](https://github.com/NixOS/nixpkgs/commit/37e1ea69c95ba286803985e8268e2ad1531f9436)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18622834945

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pdfslicer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pdfslicer

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pdfslicer

---

Error logs: `x86_64-darwin`

pdfslicer
<pre>-- Performing Test SUPPORTS_USER_DEFINED_LITERALS
-- Performing Test SUPPORTS_USER_DEFINED_LITERALS - Success
-- Performing Test HAS_NULLPTR_WARNING
-- Performing Test HAS_NULLPTR_WARNING - Success
-- Looking for open
-- Looking for open - found
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Checking for module &#x27;uuid&#x27;
--   No package &#x27;uuid&#x27; found
CMake Error at /nix/store/6cjky7lsm3n9fd1l1yfs084vawf8qs2c-cmake-4.1.1/share/cmake-4.1/Modules/FindPkgConfig.cmake:639 (message):
  The following required packages were not found:

   - uuid

Call Stack (most recent call first):
  /nix/store/6cjky7lsm3n9fd1l1yfs084vawf8qs2c-cmake-4.1.1/share/cmake-4.1/Modules/FindPkgConfig.cmake:867 (_pkg_check_modules_internal)
  third-party/stduuid/CMakeLists.txt:7 (pkg_check_modules)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pdfslicer

---

Error logs: `aarch64-darwin`

pdfslicer
<pre>-- Performing Test SUPPORTS_USER_DEFINED_LITERALS
-- Performing Test SUPPORTS_USER_DEFINED_LITERALS - Success
-- Performing Test HAS_NULLPTR_WARNING
-- Performing Test HAS_NULLPTR_WARNING - Success
-- Looking for open
-- Looking for open - found
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Checking for module &#x27;uuid&#x27;
--   No package &#x27;uuid&#x27; found
CMake Error at /nix/store/7f42ksnx9chv8clzni5k3ym0dp5sk3xq-cmake-4.1.1/share/cmake-4.1/Modules/FindPkgConfig.cmake:639 (message):
  The following required packages were not found:

   - uuid

Call Stack (most recent call first):
  /nix/store/7f42ksnx9chv8clzni5k3ym0dp5sk3xq-cmake-4.1.1/share/cmake-4.1/Modules/FindPkgConfig.cmake:867 (_pkg_check_modules_internal)
  third-party/stduuid/CMakeLists.txt:7 (pkg_check_modules)

-- Configuring incomplete, errors occurred!</pre>
