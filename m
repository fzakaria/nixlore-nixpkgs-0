From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paraview: add withQt and mpiSupport options; add paraview-headless
Date: Sun, 25 Oct 2026 16:37:38 +0000
Message-ID: <578880.c6400271420@nixpkgs.nixlore.dev>
In-Reply-To: <578880@nixpkgs.nixlore.dev>
References: <578880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578880#issuecomment-6400271420
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 578880 --additional-package paraview-headless.tests.egl-render --additional-package paraview-headless.tests.cmake-config`
Commit: [`1da2c6aa9559f74f907b91ca1af457c5af25bf61`](https://github.com/NixOS/nixpkgs/commit/1da2c6aa9559f74f907b91ca1af457c5af25bf61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1da2c6aa9559f74f907b91ca1af457c5af25bf61..pull/578880/head))
Merge: [`debe5582ac50b1ce5b717726f76842d810d83fc3`](https://github.com/NixOS/nixpkgs/commit/debe5582ac50b1ce5b717726f76842d810d83fc3)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40212082690

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- paraview-headless
- paraview-headless.tests.cmake-config
- paraview-headless.tests.egl-render

---

Error logs: `x86_64-linux`

paraview-headless
<pre>-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenMP_C: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP: TRUE (found version &quot;5.2&quot;)
-- Found double-conversion: /nix/store/z6dsczc2vcq86c84h98ji33m6v0fy4j1-double-conversion-3.4.0/lib/libdouble-conversion.so
-- Found nlohmann_json: /nix/store/sbaakpy6xqqnpx2krvysdv5qi4fw3dmx-nlohmann_json-3.12.0/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found version &quot;3.12.0&quot;)
-- Performing Test HAVE_GCC_ERROR_RETURN_TYPE
-- Performing Test HAVE_GCC_ERROR_RETURN_TYPE - Success
-- Looking for a Fortran compiler
-- Looking for a Fortran compiler - NOTFOUND
-- Performing Test CMAKE_REQUIRE_LARGE_FILE_SUPPORT
-- Performing Test CMAKE_REQUIRE_LARGE_FILE_SUPPORT - Success
-- Could not use git to determine source version, using version 6.0.1
CMake Error at CMakeLists.txt:567 (message):
  Please reconfigure VTK with the following parameters to add required
  modules: -DVTK_MODULE_ENABLE_VTK_FiltersParallelVerdict=WANT

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- paraview-headless
- paraview-headless.tests.cmake-config
- paraview-headless.tests.egl-render

---

Error logs: `aarch64-linux`

paraview-headless
<pre>-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenMP_C: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP: TRUE (found version &quot;5.2&quot;)
-- Found double-conversion: /nix/store/k5k0hmf3dd5sn315jp0pviccl87kpm0h-double-conversion-3.4.0/lib/libdouble-conversion.so
-- Found nlohmann_json: /nix/store/56lac0vzr17lgqkcwln2mxf68rm1dgvn-nlohmann_json-3.12.0/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found version &quot;3.12.0&quot;)
-- Performing Test HAVE_GCC_ERROR_RETURN_TYPE
-- Performing Test HAVE_GCC_ERROR_RETURN_TYPE - Success
-- Looking for a Fortran compiler
-- Looking for a Fortran compiler - NOTFOUND
-- Performing Test CMAKE_REQUIRE_LARGE_FILE_SUPPORT
-- Performing Test CMAKE_REQUIRE_LARGE_FILE_SUPPORT - Success
-- Could not use git to determine source version, using version 6.0.1
CMake Error at CMakeLists.txt:567 (message):
  Please reconfigure VTK with the following parameters to add required
  modules: -DVTK_MODULE_ENABLE_VTK_FiltersParallelVerdict=WANT

-- Configuring incomplete, errors occurred!</pre>
