From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libnest2d, python3Packages.libsavitar: fix build with cmake4; python3Packages.libarcus, python3Packages.pynest2d: fix build
Date: Tue, 04 Nov 2025 16:16:33 +0000
Message-ID: <458513.c3486832112@nixpkgs.nixlore.dev>
In-Reply-To: <458513@nixpkgs.nixlore.dev>
References: <458513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458513#issuecomment-3486832112
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458513`
Commit: [`dba1d9d41f0013ab2e006930119ec35b3826fb9b`](https://github.com/NixOS/nixpkgs/commit/dba1d9d41f0013ab2e006930119ec35b3826fb9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dba1d9d41f0013ab2e006930119ec35b3826fb9b..pull/458513/head))
Merge: [`00d7f454b8e7675e9f17061149d46f4ffec78b91`](https://github.com/NixOS/nixpkgs/commit/00d7f454b8e7675e9f17061149d46f4ffec78b91)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19074939585

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.pynest2d
- python313Packages.pynest2d

  :white_check_mark: 1 package built:

- libnest2d

---

Error logs: `x86_64-linux`

python312Packages.pynest2d
<pre>CMake Warning (dev) at cmake/FindSIP.cmake:27 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run &quot;cmake --help-policy CMP0148&quot; for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/lib/libpython3.12.so (found suitable version &quot;3.12.11&quot;, minimum required is &quot;3.5&quot;)
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
ModuleNotFoundError: No module named &#x27;distutils&#x27;
CMake Error at cmake/FindSIP.cmake:43 (message):
  Failed to get Python3_SITELIB.  Error:
Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.pynest2d
<pre>  are removed.  Run &quot;cmake --help-policy CMP0148&quot; for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/libpython3.13.so (found suitable version &quot;3.13.8&quot;, minimum required is &quot;3.5&quot;)
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import distutils.sysconfig; print(distutils.sysconfig.get_python_lib(plat_specific = False, standard_lib = False))
    ^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;distutils&#x27;
CMake Error at cmake/FindSIP.cmake:43 (message):
  Failed to get Python3_SITELIB.  Error:
Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.pynest2d
- python313Packages.pynest2d

  :white_check_mark: 1 package built:

- libnest2d

---

Error logs: `aarch64-linux`

python312Packages.pynest2d
<pre>CMake Warning (dev) at cmake/FindSIP.cmake:27 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run &quot;cmake --help-policy CMP0148&quot; for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/01b2c1sr1f59iccr966p1y9672qrq32x-python3-3.12.11/lib/libpython3.12.so (found suitable version &quot;3.12.11&quot;, minimum required is &quot;3.5&quot;)
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
ModuleNotFoundError: No module named &#x27;distutils&#x27;
CMake Error at cmake/FindSIP.cmake:43 (message):
  Failed to get Python3_SITELIB.  Error:
Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.pynest2d
<pre>  are removed.  Run &quot;cmake --help-policy CMP0148&quot; for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/lib/libpython3.13.so (found suitable version &quot;3.13.8&quot;, minimum required is &quot;3.5&quot;)
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import distutils.sysconfig; print(distutils.sysconfig.get_python_lib(plat_specific = False, standard_lib = False))
    ^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;distutils&#x27;
CMake Error at cmake/FindSIP.cmake:43 (message):
  Failed to get Python3_SITELIB.  Error:
Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libnest2d

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libnest2d
