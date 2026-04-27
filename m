From: "dcxo" <dcxo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gplates
Date: Mon, 27 Apr 2026 19:35:41 +0000
Message-ID: <514159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514159
X-GitHub-Login: dcxo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
nix build nixpkgs#gplates
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326983563

### Relevant log output

```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/761b7b5wh343ziih0sv7qr5r0c0q46rb-source
source root is source
Running phase: patchPhase
applying patch /nix/store/g4zicn02yfs5gjdgfxxr181rl14nwq8y-qwt-6.3-compile-error-fix.patch
patching file src/qt-widgets/KinematicGraphPicker.h
patching file src/qt-widgets/KinematicGraphsDialog.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/share/doc/GPlates -DCMAKE_INSTALL_INFODIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/include -DCMAKE_INSTALL_SBINDIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5/lib -DCMAKE_STRIP=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zg4wpr30ig8q4r2fashrnwkfnjxdywbw-gplates-2.5
-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found OpenGL: /nix/store/fdqacryg2w9kiwb94c9rzfsyff4im8xj-libglvnd-1.7.0/lib/libOpenGL.so
-- Found GLEW: /nix/store/x1xs4zgldyf64jzbvvx0qs4w0q553d9x-glew-2.2.0-dev/lib/cmake/glew/glew-config.cmake
-- Found ZLIB: /nix/store/ixhlv41i2wpl84xgjcks061dz4yssbg3-zlib-1.3.2/lib/libz.so (found version "1.3.2")
-- Targeting Unix Makefiles
-- Using /nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ compiler.
-- Boost include dirs: /nix/store/w5q9xah926s4ipz0j8v6ll9b81jny7rr-boost-1.89.0-dev/include
-- Boost libraries:    
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Using gcc version 4 or later. Adding -frounding-math
-- Found Python3: /nix/store/sz5lrsrk5d6i2kxrrv6ndck7xq411xln-python3-3.13.12-env/bin/python3.13 (found version "3.13.12") found components: Interpreter Development NumPy Development.Module Development.Embed
CMake Warning (dev) at src/CMakeLists.txt:183 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/w5q9xah926s4ipz0j8v6ll9b81jny7rr-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake (found suitable version "1.89.0", minimum required is "1.35")
CMake Warning (dev) at src/CMakeLists.txt:203 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/w5q9xah926s4ipz0j8v6ll9b81jny7rr-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by "boost_system"
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of "boost_system" to CMAKE_PREFIX_PATH or set
  "boost_system_DIR" to a directory containing one of the above files.  If
  "boost_system" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/w5q9xah926s4ipz0j8v6ll9b81jny7rr-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  src/CMakeLists.txt:203 (find_package)


-- Configuring incomplete, errors occurred!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514159
