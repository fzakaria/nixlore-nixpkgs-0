From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-05-04 -> 0-unstable-2026-06-05, chromium-hsts-preload-list: init at 151.0.7891.2
Date: Fri, 05 Jun 2026 07:11:55 +0000
Message-ID: <528042.c4629083759@nixpkgs.nixlore.dev>
In-Reply-To: <528042@nixpkgs.nixlore.dev>
References: <528042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528042#issuecomment-4629083759
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528042`
Commit: [`c69de59bed113be21e3e83da41ebb40bed032589`](https://github.com/NixOS/nixpkgs/commit/c69de59bed113be21e3e83da41ebb40bed032589) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c69de59bed113be21e3e83da41ebb40bed032589..pull/528042/head))
Merge: [`7a2e7d624a56a0609b08515accfb1c37a33c5b49`](https://github.com/NixOS/nixpkgs/commit/7a2e7d624a56a0609b08515accfb1c37a33c5b49)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/27000774250

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ladybird

---

ladybird
<pre>-- Detecting CXX compile features - done
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:--gdb-index
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:--gdb-index - Failed
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:-Bsymbolic-non-weak-functions
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:-Bsymbolic-non-weak-functions - Failed
-- Found PkgConfig: /nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libedit&#x27;
--   No package &#x27;libedit&#x27; found
CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:639 (message):
  The following required packages were not found:

   - libedit

Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:867 (_pkg_check_modules_internal)
  Meta/CMake/check_for_dependencies.cmake:6 (pkg_check_modules)
  CMakeLists.txt:55 (include)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ladybird

---

ladybird
<pre>-- Detecting CXX compile features - done
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:--gdb-index
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:--gdb-index - Failed
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:-Bsymbolic-non-weak-functions
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:-Bsymbolic-non-weak-functions - Failed
-- Found PkgConfig: /nix/store/c7vwy0gl1q0agl2h22gi0m9dg7xxad2l-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libedit&#x27;
--   No package &#x27;libedit&#x27; found
CMake Error at /nix/store/nkcpxjifkambzlrwh27a8igvhnbchibg-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:639 (message):
  The following required packages were not found:

   - libedit

Call Stack (most recent call first):
  /nix/store/nkcpxjifkambzlrwh27a8igvhnbchibg-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:867 (_pkg_check_modules_internal)
  Meta/CMake/check_for_dependencies.cmake:6 (pkg_check_modules)
  CMakeLists.txt:55 (include)

-- Configuring incomplete, errors occurred!</pre>
