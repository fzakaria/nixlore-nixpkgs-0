From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyside6-qtads: fix build
Date: Tue, 19 May 2026 13:23:58 +0000
Message-ID: <509469.c4488186128@nixpkgs.nixlore.dev>
In-Reply-To: <509469@nixpkgs.nixlore.dev>
References: <509469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509469#issuecomment-4488186128
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509469`
Commit: `52bcba025457eb9dbf67ace4465ac389ac910c4c`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- angr-management
- angr-management.dist
- python313Packages.pyside6-qtads
- python313Packages.pyside6-qtads.dist
- python314Packages.pyside6-qtads
- python314Packages.pyside6-qtads.dist

---

Error logs: `x86_64-linux`

python313Packages.pyside6-qtads
<pre>  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/bycak2hca04836xd679w4bq5wyhikq6z-python3.13-cmake-build-extension-0.6.1/lib/python3.13/site-packages/cmake_build_extension/build_extension.py&quot;, line 114, in run
    self.build_extension(ext)
    ~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/bycak2hca04836xd679w4bq5wyhikq6z-python3.13-cmake-build-extension-0.6.1/lib/python3.13/site-packages/cmake_build_extension/build_extension.py&quot;, line 241, in build_extension
    subprocess.check_call(configure_command)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;-S&#x27;, &#x27;/build/source&#x27;, &#x27;-B&#x27;, &#x27;/build/source/build/temp.linux-x86_64-cpython-313_PySide6-QtAds&#x27;, &#x27;-G&#x27;, &#x27;Ninja&#x27;, &#x27;-DCMAKE_MAKE_PROGRAM=/nix/store/jsc9w2682bi4x3l2zsx67sja5h1mif9b-python3.13-ninja-1.13.2/bin/ninja&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DCMAKE_INSTALL_PREFIX:PATH=/build/source/build/lib.linux-x86_64-cpython-313/PySide6QtAds&#x27;, &#x27;-DBUILD_EXAMPLES:BOOL=OFF&#x27;, &#x27;-DBUILD_STATIC:BOOL=ON&#x27;, &#x27;-DADS_VERSION=4.5.0&#x27;, &#x27;-DPython3_ROOT_DIR=/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13&#x27;, &#x27;-Dshiboken_generator_path=/nix/store/7cbpfajskn4hni009h34bg7i99ha79gv-shiboken6-6.11.0/bin&#x27;, &#x27;-Dpyside_path=/nix/store/7k5706vhxnidhqn0vzdn0x70x0g746ky-pyside6-6.11.0/share/PySide6&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.pyside6-qtads
<pre>  File &quot;/nix/store/fk1zb1b5dicpz0szbg663km13z140q1z-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/cmd.py&quot;, line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/fk1zb1b5dicpz0szbg663km13z140q1z-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/fk1zb1b5dicpz0szbg663km13z140q1z-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/1wil74wgw5z99kp8pj2x06h92pjnpa0k-python3.14-cmake-build-extension-0.6.1/lib/python3.14/site-packages/cmake_build_extension/build_extension.py&quot;, line 114, in run
    self.build_extension(ext)
    ~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/1wil74wgw5z99kp8pj2x06h92pjnpa0k-python3.14-cmake-build-extension-0.6.1/lib/python3.14/site-packages/cmake_build_extension/build_extension.py&quot;, line 241, in build_extension
    subprocess.check_call(configure_command)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;-S&#x27;, &#x27;/build/source&#x27;, &#x27;-B&#x27;, &#x27;/build/source/build/temp.linux-x86_64-cpython-314_PySide6-QtAds&#x27;, &#x27;-G&#x27;, &#x27;Ninja&#x27;, &#x27;-DCMAKE_MAKE_PROGRAM=/nix/store/rg2rc2fxnkv5axh91sfgmv1ivr7mgags-python3.14-ninja-1.13.2/bin/ninja&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DCMAKE_INSTALL_PREFIX:PATH=/build/source/build/lib.linux-x86_64-cpython-314/PySide6QtAds&#x27;, &#x27;-DBUILD_EXAMPLES:BOOL=OFF&#x27;, &#x27;-DBUILD_STATIC:BOOL=ON&#x27;, &#x27;-DADS_VERSION=4.5.0&#x27;, &#x27;-DPython3_ROOT_DIR=/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/bin/python3.14&#x27;, &#x27;-Dshiboken_generator_path=/nix/store/i3zzrmv3f6hndcq234y8y8lf19d45ddh-shiboken6-6.11.0/bin&#x27;, &#x27;-Dpyside_path=/nix/store/shcj4d6hgrraizixxzlky7pckbci3nap-pyside6-6.11.0/share/PySide6&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
```
-- Shiboken6Config: Using default python: .abi3
-- Found Python: /nix/store/h3q2g9wq4x3q84164qsfm3lz5djj0bf3-python3-3.12.13/bin/python3.12 (found suitable version "3.12.13", minimum required is "3") found components: Interpreter Development.Module
-- PYTHON_LIMITED_LIBRARIES: 
-- SHIBOKEN_PYTHON_INCLUDE_DIRS computed to value: '/nix/store/h3q2g9wq4x3q84164qsfm3lz5djj0bf3-python3-3.12.13/include/python3.12'
-- SHIBOKEN_PYTHON_LIBRARIES computed to value: ''
-- libshiboken built for Release
-- Shiboken module path: /nix/store/syi1izxs2r7ggh2krccswd2hi4gv8inh-shiboken6-6.11.0/lib/python3.12/site-packages/shiboken6
-- Shiboken generator path: /nix/store/syi1izxs2r7ggh2krccswd2hi4gv8inh-shiboken6-6.11.0/bin
-- PySide path: /nix/store/sxpwl16fiinm3b4l68liwc8i34z774y1-pyside6-6.11.0/share/PySide6
-- Python include path: /nix/store/h3q2g9wq4x3q84164qsfm3lz5djj0bf3-python3-3.12.13/include/python3.12
-- Shiboken include path: /nix/store/syi1izxs2r7ggh2krccswd2hi4gv8inh-shiboken6-6.11.0/shiboken6/include;/nix/store/h3q2g9wq4x3q84164qsfm3lz5djj0bf3-python3-3.12.13/include/python3.12
-- PySide include path: /nix/store/sxpwl16fiinm3b4l68liwc8i34z774y1-pyside6-6.11.0/PySide6/include
-- Python linking data: /nix/store/h3q2g9wq4x3q84164qsfm3lz5djj0bf3-python3-3.12.13/lib;python3.12
-- Shiboken module shared libraries: 
-- PySide shared libraries: /nix/store/sxpwl16fiinm3b4l68liwc8i34z774y1-pyside6-6.11.0/lib/libpyside6.abi3.so.6.11
CMake Error at CMakeLists.txt:134 (message):
  Shiboken executable not found at path:
  /nix/store/syi1izxs2r7ggh2krccswd2hi4gv8inh-shiboken6-6.11.0/bin/shiboken6
```
There's no `bin` in that `shiboken6` path:
```console
$ ls /nix/store/syi1izxs2r7ggh2krccswd2hi4gv8inh-shiboken6-6.11.0
lib  nix-support  shiboken6
```
