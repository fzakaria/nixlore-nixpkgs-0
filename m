From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.islpy: use isl_0_27; remove unused imath
Date: Thu, 25 Sep 2025 13:04:51 +0000
Message-ID: <445932.c3333880341@nixpkgs.nixlore.dev>
In-Reply-To: <445932@nixpkgs.nixlore.dev>
References: <445932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445932#issuecomment-3333880341
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445932`
Commit: [`a271bfc8e73d8ef2c88f9ddea9c3d2a1c80c6e56`](https://github.com/NixOS/nixpkgs/commit/a271bfc8e73d8ef2c88f9ddea9c3d2a1c80c6e56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a271bfc8e73d8ef2c88f9ddea9c3d2a1c80c6e56..pull/445932/head))
Merge: [`11155a85e08d3f37927d2af7a7be0386b3ecf77e`](https://github.com/NixOS/nixpkgs/commit/11155a85e08d3f37927d2af7a7be0386b3ecf77e)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/18008169254

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.islpy
- python313Packages.islpy.dist
- python313Packages.loopy
- python313Packages.loopy.dist

---

Error logs: `x86_64-linux`

python312Packages.islpy
<pre>-- Configuring done (3.5s)
CMake Error at /nix/store/3jlriigzwra0mpm02rljljndrb6iqjm0-python3.12-nanobind-2.8.0/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/3jlriigzwra0mpm02rljljndrb6iqjm0-python3.12-nanobind-2.8.0/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.islpy
<pre>-- Configuring done (3.2s)
CMake Error at /nix/store/apfl2f76j9vsfjk9l3wikbnkvpawd2zg-python3.13-nanobind-2.8.0/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/apfl2f76j9vsfjk9l3wikbnkvpawd2zg-python3.13-nanobind-2.8.0/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.islpy
- python313Packages.islpy.dist
- python313Packages.loopy
- python313Packages.loopy.dist

---

Error logs: `aarch64-linux`

python312Packages.islpy
<pre>-- Configuring done (1.8s)
CMake Error at /nix/store/isczb2jw0mk6y8caiidks7h5y819cnqy-python3.12-nanobind-2.8.0/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/isczb2jw0mk6y8caiidks7h5y819cnqy-python3.12-nanobind-2.8.0/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.islpy
<pre>-- Configuring done (1.5s)
CMake Error at /nix/store/y46ma975bc18f9mi2z8v4j6vma5irxfn-python3.13-nanobind-2.8.0/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/y46ma975bc18f9mi2z8v4j6vma5irxfn-python3.13-nanobind-2.8.0/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python313Packages.islpy
- python313Packages.islpy.dist
- python313Packages.loopy
- python313Packages.loopy.dist

---

Error logs: `x86_64-darwin`

python312Packages.islpy
<pre>-- Configuring done (26.7s)
CMake Error at /nix/store/msvcm1ih50x18455yz9hsbyfx6fwigvq-python3.12-nanobind-2.8.0/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/msvcm1ih50x18455yz9hsbyfx6fwigvq-python3.12-nanobind-2.8.0/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.islpy
<pre>-- Configuring done (26.7s)
CMake Error at /nix/store/b3qhwpdngb6i3wsp3a7gv3w0b21ssf6y-python3.13-nanobind-2.8.0/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/b3qhwpdngb6i3wsp3a7gv3w0b21ssf6y-python3.13-nanobind-2.8.0/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.islpy
- python313Packages.islpy.dist
- python313Packages.loopy
- python313Packages.loopy.dist

---

Error logs: `aarch64-darwin`

python312Packages.islpy
<pre>-- Configuring done (2.2s)
CMake Error at /nix/store/9sk434pkmll38i531xh5jgrxq6x32kjk-python3.12-nanobind-2.8.0/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/9sk434pkmll38i531xh5jgrxq6x32kjk-python3.12-nanobind-2.8.0/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.islpy
<pre>-- Configuring done (2.1s)
CMake Error at /nix/store/aqiggwrr57hn15s5sblc77b21r6x3q2b-python3.13-nanobind-2.8.0/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/aqiggwrr57hn15s5sblc77b21r6x3q2b-python3.13-nanobind-2.8.0/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
