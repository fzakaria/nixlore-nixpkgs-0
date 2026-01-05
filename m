From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] python314 failures
Date: Mon, 05 Jan 2026 01:53:20 +0000
Message-ID: <475732.c3708683007@nixpkgs.nixlore.dev>
In-Reply-To: <475732@nixpkgs.nixlore.dev>
References: <475732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475732#issuecomment-3708683007
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build coincurve using python314 on x86_64-darwin based off the Hydra build: https://hydra.nixos.org/build/318143637

    build logs
```console
building '/nix/store/2b84ckazlyb1w4w7z5rhhncff3k41b1j-python3.14-coincurve-21.0.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/y0qczm5g8hz8ja54rs7557pmf1lksnwy-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_utils.py"
Running phase: patchPhase
applying patch /nix/store/zbbakvhj5g6xv2dmxm0vqkbjvmw4sayb-19597b0869803acfc669d916e43c669e9ffcced7.patch
patching file hatch_build.py
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
*** scikit-build-core 0.11.5 using CMake 4.1.2 (wheel)
*** Configuring CMake...
loading initial cache file /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/CMakeInit.txt
-- The C compiler identification is Clang 21.1.7
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/2di6h0ns24lld4knilkxxrgpnk18jyy8-clang-wrapper-21.1.7/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Found Python: /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 (found suitable version "3.14.2", minimum required is "3") found components: Interpreter Development.Module Development.SABIModule
-- Found PkgConfig: /nix/store/kc1h0p3np0kcz1yqd605cds0yhb2gf1j-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'libsecp256k1>=0.6.0'
--   Found libsecp256k1, version 0.6.0
CMake Warning at cm_library_cffi_headers/CMakeLists.txt:20 (message):
  Using system library secp256k1.  The list of headers is set to:
  <system_include>/*secp256k1/*.h


--    Generating CFFI header for /nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include/secp256k1.h;/nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include/secp256k1_ecdh.h;/nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include/secp256k1_ellswift.h;/nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include/secp256k1_extrakeys.h;/nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include/secp256k1_musig.h;/nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include/secp256k1_preallocated.h;/nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include/secp256k1_recovery.h;/nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include/secp256k1_schnorrsig.h
-- Found Python3: /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 (found version "3.14.2") found components: Interpreter
-- CFFI C-file is built for a SHARED system library
-- Vendored system library found: secp256k1
-- Configuring done (13.5s)
-- Generating done (0.1s)
-- Build files have been written to: /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build
*** Building project with Ninja...
Change Dir: '/nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build'

Run Build Command(s): /nix/store/8sfdsryhg4dg0yaz28caxka2gn2b6pnh-ninja-1.13.2/bin/ninja -v
[1/11] cd /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers && /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 /nix/var/nix/builds/nix-57249-2381802672/source/cm_library_cffi_headers/compose_cffi_headers.py /nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include secp256k1_ecdh.h /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers
[2/11] cd /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers && /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 /nix/var/nix/builds/nix-57249-2381802672/source/cm_library_cffi_headers/compose_cffi_headers.py /nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include secp256k1_ellswift.h /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers
[3/11] cd /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers && /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 /nix/var/nix/builds/nix-57249-2381802672/source/cm_library_cffi_headers/compose_cffi_headers.py /nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include secp256k1.h /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers
[4/11] cd /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers && /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 /nix/var/nix/builds/nix-57249-2381802672/source/cm_library_cffi_headers/compose_cffi_headers.py /nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include secp256k1_extrakeys.h /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers
[5/11] cd /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers && /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 /nix/var/nix/builds/nix-57249-2381802672/source/cm_library_cffi_headers/compose_cffi_headers.py /nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include secp256k1_musig.h /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers
[6/11] cd /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers && /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 /nix/var/nix/builds/nix-57249-2381802672/source/cm_library_cffi_headers/compose_cffi_headers.py /nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include secp256k1_preallocated.h /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers
[7/11] cd /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers && /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 /nix/var/nix/builds/nix-57249-2381802672/source/cm_library_cffi_headers/compose_cffi_headers.py /nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include secp256k1_recovery.h /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers
[8/11] cd /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers && /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 /nix/var/nix/builds/nix-57249-2381802672/source/cm_library_cffi_headers/compose_cffi_headers.py /nix/store/y6zbyk6lz7lrwz4rnr3gqqvab7xh8xxy-secp256k1-0.6.0/include secp256k1_schnorrsig.h /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers
[9/11] cd /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_c_file && /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/bin/python3.14 /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_c_file/build.py /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_cffi_headers /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_c_file/secp256k1_cffi_bindings.c 'OFF'
INFO:root:Starting CFFI build process...
INFO:root:   Static False...
INFO:root:   Including secp256k1.h...
INFO:root:   Including secp256k1_ecdh.h...
INFO:root:   Including secp256k1_ellswift.h...
INFO:root:   Including secp256k1_extrakeys.h...
INFO:root:   Including secp256k1_musig.h...
INFO:root:   Including secp256k1_preallocated.h...
INFO:root:   Including secp256k1_recovery.h...
INFO:root:   Including secp256k1_schnorrsig.h...
INFO:root:   Generated C code: /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_c_file/secp256k1_cffi_bindings.c
generating /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_c_file/secp256k1_cffi_bindings.c
[10/11] /nix/store/2di6h0ns24lld4knilkxxrgpnk18jyy8-clang-wrapper-21.1.7/bin/clang -DIS_MACOS -DPy_LIMITED_API -D_libsecp256k1_EXPORTS -isystem /nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/include/python3.14 -O3 -DNDEBUG -isysroot /nix/store/8zd6sdzan3prxdvgj8fmzsm2if34la4q-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -fPIC -MD -MT cm_python_module/CMakeFiles/_libsecp256k1.dir/__/_gen_c_file/secp256k1_cffi_bindings.c.o -MF cm_python_module/CMakeFiles/_libsecp256k1.dir/__/_gen_c_file/secp256k1_cffi_bindings.c.o.d -o cm_python_module/CMakeFiles/_libsecp256k1.dir/__/_gen_c_file/secp256k1_cffi_bindings.c.o -c /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/build/_gen_c_file/secp256k1_cffi_bindings.c
[11/11] : && /nix/store/2di6h0ns24lld4knilkxxrgpnk18jyy8-clang-wrapper-21.1.7/bin/clang -O3 -DNDEBUG -isysroot /nix/store/8zd6sdzan3prxdvgj8fmzsm2if34la4q-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -bundle -Wl,-headerpad_max_install_names -Xlinker -undefined -Xlinker dynamic_lookup -o cm_python_module/_libsecp256k1.cpython-314-darwin.so cm_python_module/CMakeFiles/_libsecp256k1.dir/__/_gen_c_file/secp256k1_cffi_bindings.c.o  -lsecp256k1 && :

*** Installing project into wheel...
-- Install configuration: "Release"
-- Installing: /nix/var/nix/builds/nix-57249-2381802672/tmpicdiuht5/wheel/platlib/coincurve/_libsecp256k1.cpython-314-darwin.so
Successfully built coincurve-21.0.0-cp314-cp314-macosx_14_0_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for coincurve-21.0.0-cp314-cp314-macosx_14_0_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed coincurve-21.0.0-cp314-cp314-macosx_14_0_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-57249-2381802672/ in /nix/store/7lmgbig0yl1zv64whz0lv7iay8wjm104-python3.14-coincurve-21.0.0...
patching script interpreter paths in /nix/store/7lmgbig0yl1zv64whz0lv7iay8wjm104-python3.14-coincurve-21.0.0
stripping (with command strip and flags -S) in  /nix/store/7lmgbig0yl1zv64whz0lv7iay8wjm104-python3.14-coincurve-21.0.0/lib
checking for references to /nix/var/nix/builds/nix-57249-2381802672/ in /nix/store/f3zvsqximqz9grsgfc26dnardnygk2sn-python3.14-coincurve-21.0.0-dist...
patching script interpreter paths in /nix/store/f3zvsqximqz9grsgfc26dnardnygk2sn-python3.14-coincurve-21.0.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: coincurve
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.14.2, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-57249-2381802672/source
configfile: pyproject.toml
collected 49 items

tests/test_ecdsa.py .                                                    [  2%]
tests/test_flags.py ....                                                 [ 10%]
tests/test_keys.py ................................                      [ 75%]
tests/test_utils.py ............                                         [100%]

============================== 49 passed in 0.21s ==============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/7lmgbig0yl1zv64whz0lv7iay8wjm104-python3.14-coincurve-21.0.0
```
