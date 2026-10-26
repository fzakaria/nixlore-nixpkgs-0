From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paraview: add withQt and mpiSupport options; add paraview-headless
Date: Mon, 26 Oct 2026 08:30:32 +0000
Message-ID: <578880.c6411610053@nixpkgs.nixlore.dev>
In-Reply-To: <578880@nixpkgs.nixlore.dev>
References: <578880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578880#issuecomment-6411610053
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 578880 --package paraview-headless --package paraview-headless.tests.cmake-config`
Commit: [`129cd774991375e798101db3deea6cabf8ce4a6e`](https://github.com/NixOS/nixpkgs/commit/129cd774991375e798101db3deea6cabf8ce4a6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/129cd774991375e798101db3deea6cabf8ce4a6e..pull/578880/head))
Merge: [`f806b608a151789a38cf1916a7dd41460e1ec6ab`](https://github.com/NixOS/nixpkgs/commit/f806b608a151789a38cf1916a7dd41460e1ec6ab)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40281215037

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- paraview-headless
- paraview-headless.tests.cmake-config

---

Error logs: `aarch64-darwin`

paraview-headless
<pre>-- Found ZLIB: /nix/store/arspcb0pa15f9f2b079k1kpqik297fxz-zlib-1.3.2/lib/libz.dylib (found version &quot;1.3.2&quot;)
-- Found PNG: /nix/store/ris9h2j98y74xfxinh3cani5amdxzf3h-libpng-apng-1.6.59/lib/libpng.dylib (found version &quot;1.6.59&quot;)
-- Found JPEG: /nix/store/xzz66c9wg7q69wj2azl8xrg1i4nph5lc-libjpeg-turbo-3.2.0/lib/libjpeg.dylib (found version &quot;62&quot;)
-- Found Freetype: /nix/store/0im2flmipb2chdnbxd2ncgkbqmnsmj38-freetype-2.14.3/lib/libfreetype.dylib (found version &quot;2.14.3&quot;)
-- Found ExprTk: /nix/store/nxy2qyd9hlk9cwsjdh7ag422p2ndq94v-exprtk-0.0.3/include (found suitable version &quot;2.718281828459045235360287471352662497757247093699959574966967627724076630353547594571382178525166427427466391932003059921817413596629043572900334295260595630738132&quot;, minimum required is &quot;0.0.3&quot;)
-- Found OpenMP_C: -fopenmp=libomp (found version &quot;5.1&quot;)
-- Found OpenMP_CXX: -fopenmp=libomp (found version &quot;5.1&quot;)
-- Found OpenMP_C: -fopenmp=libomp (found version &quot;5.1&quot;)
-- Found OpenMP_CXX: -fopenmp=libomp (found version &quot;5.1&quot;)
CMake Error at /nix/store/fsdy1l7x2ybpry7lrhw2m7r6w8jvp01i-cmake-4.4.4/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) (found
  suitable version &quot;3.14.8&quot;, minimum required is &quot;3.3&quot;)
Call Stack (most recent call first):
  /nix/store/fsdy1l7x2ybpry7lrhw2m7r6w8jvp01i-cmake-4.4.4/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/fsdy1l7x2ybpry7lrhw2m7r6w8jvp01i-cmake-4.4.4/share/cmake-4.4/Modules/FindPython/Support.cmake:4426 (find_package_handle_standard_args)
  /nix/store/fsdy1l7x2ybpry7lrhw2m7r6w8jvp01i-cmake-4.4.4/share/cmake-4.4/Modules/FindPython3.cmake:699 (include)
  CMakeLists.txt:606 (find_package)

-- Configuring incomplete, errors occurred!</pre>
