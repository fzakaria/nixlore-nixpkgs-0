From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paraview: add withQt and mpiSupport options; add paraview-headless
Date: Mon, 26 Oct 2026 08:27:38 +0000
Message-ID: <578880.c6411561090@nixpkgs.nixlore.dev>
In-Reply-To: <578880@nixpkgs.nixlore.dev>
References: <578880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578880#issuecomment-6411561090
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 578880 --package paraview-headless --package paraview-headless.tests.egl-render --package paraview-headless.tests.cmake-config`
Commit: [`129cd774991375e798101db3deea6cabf8ce4a6e`](https://github.com/NixOS/nixpkgs/commit/129cd774991375e798101db3deea6cabf8ce4a6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/129cd774991375e798101db3deea6cabf8ce4a6e..pull/578880/head))
Merge: [`f806b608a151789a38cf1916a7dd41460e1ec6ab`](https://github.com/NixOS/nixpkgs/commit/f806b608a151789a38cf1916a7dd41460e1ec6ab)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40281203532

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- paraview-headless
- paraview-headless.tests.cmake-config
- paraview-headless.tests.egl-render

---

Error logs: `x86_64-linux`

paraview-headless
<pre>-- Found ZLIB: /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib/libz.so (found version &quot;1.3.2&quot;)
-- Found PNG: /nix/store/f0x9fvndvxhjcr6ggbl0di49ba5alfzm-libpng-apng-1.6.59/lib/libpng.so (found version &quot;1.6.59&quot;)
-- Found JPEG: /nix/store/aliq9nclm4w66msq9mkjhhv2lg98al2c-libjpeg-turbo-3.2.0/lib/libjpeg.so (found version &quot;62&quot;)
-- Found Freetype: /nix/store/zj7yb55h1zpmxmw6dp817n6y0370wji0-freetype-2.14.3/lib/libfreetype.so (found version &quot;2.14.3&quot;)
-- Found ExprTk: /nix/store/p53n8hfdyyp82ricb5d9ba5xryvyrxl5-exprtk-0.0.3/include (found suitable version &quot;2.718281828459045235360287471352662497757247093699959574966967627724076630353547594571382178525166427427466391932003059921817413596629043572900334295260595630738132&quot;, minimum required is &quot;0.0.3&quot;)
-- Found OpenMP_C: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP_C: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;5.2&quot;)
CMake Error at /nix/store/rlpcs1h48m058z811xxkn5672v77p5qj-cmake-4.4.4/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) (found
  suitable version &quot;3.14.8&quot;, minimum required is &quot;3.3&quot;)
Call Stack (most recent call first):
  /nix/store/rlpcs1h48m058z811xxkn5672v77p5qj-cmake-4.4.4/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/rlpcs1h48m058z811xxkn5672v77p5qj-cmake-4.4.4/share/cmake-4.4/Modules/FindPython/Support.cmake:4426 (find_package_handle_standard_args)
  /nix/store/rlpcs1h48m058z811xxkn5672v77p5qj-cmake-4.4.4/share/cmake-4.4/Modules/FindPython3.cmake:699 (include)
  CMakeLists.txt:606 (find_package)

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
<pre>-- Found ZLIB: /nix/store/nw9zbfc171gdsali7fcgl6rayfy5ykkx-zlib-1.3.2/lib/libz.so (found version &quot;1.3.2&quot;)
-- Found PNG: /nix/store/6prhznz9mhn4021ag2wmx9vn8ssckin5-libpng-apng-1.6.59/lib/libpng.so (found version &quot;1.6.59&quot;)
-- Found JPEG: /nix/store/y7pf3gvzmwpq59fsirl77p1hh180j5h3-libjpeg-turbo-3.2.0/lib/libjpeg.so (found version &quot;62&quot;)
-- Found Freetype: /nix/store/dqzr6g6hhn2p0b9rg62nfibv2ma37g2a-freetype-2.14.3/lib/libfreetype.so (found version &quot;2.14.3&quot;)
-- Found ExprTk: /nix/store/pqxz7inqsznc57x14g7swigk2v5rgxhs-exprtk-0.0.3/include (found suitable version &quot;2.718281828459045235360287471352662497757247093699959574966967627724076630353547594571382178525166427427466391932003059921817413596629043572900334295260595630738132&quot;, minimum required is &quot;0.0.3&quot;)
-- Found OpenMP_C: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP_C: -fopenmp (found version &quot;5.2&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;5.2&quot;)
CMake Error at /nix/store/8fp7iplwh21cb85fs1db8kmdhdnjfqyl-cmake-4.4.4/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) (found
  suitable version &quot;3.14.8&quot;, minimum required is &quot;3.3&quot;)
Call Stack (most recent call first):
  /nix/store/8fp7iplwh21cb85fs1db8kmdhdnjfqyl-cmake-4.4.4/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/8fp7iplwh21cb85fs1db8kmdhdnjfqyl-cmake-4.4.4/share/cmake-4.4/Modules/FindPython/Support.cmake:4426 (find_package_handle_standard_args)
  /nix/store/8fp7iplwh21cb85fs1db8kmdhdnjfqyl-cmake-4.4.4/share/cmake-4.4/Modules/FindPython3.cmake:699 (include)
  CMakeLists.txt:606 (find_package)

-- Configuring incomplete, errors occurred!</pre>
