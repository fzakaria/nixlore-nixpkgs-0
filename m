From: "arturocs" <arturocs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro.dolphin
Date: Thu, 09 Oct 2025 06:34:23 +0000
Message-ID: <450196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450196
X-GitHub-Login: arturocs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-shell -I nixpkgs=channel:nixos-unstable -p libretro.dolphin`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/search?query=libretro.dolphin

### Relevant log output
```console
unpacking 'https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz' into the Git cache...
this derivation will be built:
  /nix/store/dw20422ghz0jzamcj27102fm7inw50ix-libretro-dolphin-0-unstable-2025-08-05.drv
building '/nix/store/dw20422ghz0jzamcj27102fm7inw50ix-libretro-dolphin-0-unstable-2025-08-05.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/n1ygsb1vbhs0cc9b04jkaa805hj57xv0-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./Externals/libusb/libusb/os/haiku/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./Externals/libusb/libusb/os/haiku/config.guess
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/share/doc/dolphin-emu -DCMAKE_INSTALL_INFODIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ripdrjzw7q4ffnkf10r3jv11vf9yhhrc-libretro-dolphin-0-unstable-2025-08-05 -DLIBRETRO=ON -DLIBRETRO_STATIC=1 -DENABLE_QT=OFF -DENABLE_LTO=OFF -DUSE_UPNP=OFF -DUSE_DISCORD_PRESENCE=OFF
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Detected architecture: x86_64
-- Performing Test FLAG_C_HAVE_SSE2
-- Performing Test FLAG_C_HAVE_SSE2 - Success
-- Performing Test FLAG_CXX_HAVE_SSE2
-- Performing Test FLAG_CXX_HAVE_SSE2 - Success
-- Performing Test FLAG_C_HAVE_WALL
-- Performing Test FLAG_C_HAVE_WALL - Success
-- Performing Test FLAG_CXX_HAVE_WALL
-- Performing Test FLAG_CXX_HAVE_WALL - Success
-- Performing Test FLAG_C_TYPE_LIMITS
-- Performing Test FLAG_C_TYPE_LIMITS - Success
-- Performing Test FLAG_CXX_TYPE_LIMITS
-- Performing Test FLAG_CXX_TYPE_LIMITS - Success
-- Performing Test FLAG_C_SIGN_COMPARE
-- Performing Test FLAG_C_SIGN_COMPARE - Success
-- Performing Test FLAG_CXX_SIGN_COMPARE
-- Performing Test FLAG_CXX_SIGN_COMPARE - Success
-- Performing Test FLAG_C_IGNORED_QUALIFIERS
-- Performing Test FLAG_C_IGNORED_QUALIFIERS - Success
-- Performing Test FLAG_CXX_IGNORED_QUALIFIERS
-- Performing Test FLAG_CXX_IGNORED_QUALIFIERS - Success
-- Performing Test FLAG_C_UNINITIALIZED
-- Performing Test FLAG_C_UNINITIALIZED - Success
-- Performing Test FLAG_CXX_UNINITIALIZED
-- Performing Test FLAG_CXX_UNINITIALIZED - Success
-- Performing Test FLAG_C_LOGICAL_OP
-- Performing Test FLAG_C_LOGICAL_OP - Success
-- Performing Test FLAG_CXX_LOGICAL_OP
-- Performing Test FLAG_CXX_LOGICAL_OP - Success
-- Performing Test FLAG_C_SHADOW
-- Performing Test FLAG_C_SHADOW - Success
-- Performing Test FLAG_CXX_SHADOW
-- Performing Test FLAG_CXX_SHADOW - Success
-- Performing Test FLAG_C_INIT_SELF
-- Performing Test FLAG_C_INIT_SELF - Success
-- Performing Test FLAG_CXX_INIT_SELF
-- Performing Test FLAG_CXX_INIT_SELF - Success
-- Performing Test FLAG_C_MISSING_DECLARATIONS
-- Performing Test FLAG_C_MISSING_DECLARATIONS - Success
-- Performing Test FLAG_CXX_MISSING_DECLARATIONS
-- Performing Test FLAG_CXX_MISSING_DECLARATIONS - Success
-- Performing Test FLAG_C_MISSING_VARIABLE_DECLARATIONS
-- Performing Test FLAG_C_MISSING_VARIABLE_DECLARATIONS - Success
-- Performing Test FLAG_CXX_MISSING_VARIABLE_DECLARATIONS
-- Performing Test FLAG_CXX_MISSING_VARIABLE_DECLARATIONS - Failed
-- Performing Test FLAG_C_NO_STRICT_ALIASING
-- Performing Test FLAG_C_NO_STRICT_ALIASING - Success
-- Performing Test FLAG_CXX_NO_STRICT_ALIASING
-- Performing Test FLAG_CXX_NO_STRICT_ALIASING - Success
-- Performing Test FLAG_C_NO_EXCEPTIONS
-- Performing Test FLAG_C_NO_EXCEPTIONS - Success
-- Performing Test FLAG_CXX_NO_EXCEPTIONS
-- Performing Test FLAG_CXX_NO_EXCEPTIONS - Success
-- Performing Test FLAG_C_VISIBILITY_INLINES_HIDDEN
-- Performing Test FLAG_C_VISIBILITY_INLINES_HIDDEN - Failed
-- Performing Test FLAG_CXX_VISIBILITY_INLINES_HIDDEN
-- Performing Test FLAG_CXX_VISIBILITY_INLINES_HIDDEN - Success
-- Performing Test FLAG_C_VISIBILITY_HIDDEN
-- Performing Test FLAG_C_VISIBILITY_HIDDEN - Success
-- Performing Test FLAG_CXX_VISIBILITY_HIDDEN
-- Performing Test FLAG_CXX_VISIBILITY_HIDDEN - Success
-- Performing Test FLAG_C_FOMIT_FRAME_POINTER
-- Performing Test FLAG_C_FOMIT_FRAME_POINTER - Success
-- Performing Test FLAG_CXX_FOMIT_FRAME_POINTER
-- Performing Test FLAG_CXX_FOMIT_FRAME_POINTER - Success
-- Performing Test FLAG_C_GGDB
-- Performing Test FLAG_C_GGDB - Success
-- Performing Test FLAG_CXX_GGDB
-- Performing Test FLAG_CXX_GGDB - Success
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test FLAG_C_FPIC
-- Performing Test FLAG_C_FPIC - Success
-- Performing Test FLAG_CXX_FPIC
-- Performing Test FLAG_CXX_FPIC - Success
-- Found PkgConfig: /nix/store/k9s1w95rqfr14lb5xms1lwzrq1yiinzz-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found OpenGL: /nix/store/mgppy9n5qcj0i8g5n4zk0a2mdvnhgcf7-libglvnd-1.7.0/lib/libOpenGL.so
-- Found X11: /nix/store/gd1i6p712i3mbniq9ynmqzzx8l21h5qq-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/nhn2bjwsbjgj5m0qd0py9fzz13q7yjzz-libx11-1.8.12/lib/libX11.so;/nix/store/3gpdyj3b41i1n8sf6x7ldalv03xb01d8-libxext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/nhn2bjwsbjgj5m0qd0py9fzz13q7yjzz-libx11-1.8.12/lib/libX11.so;/nix/store/3gpdyj3b41i1n8sf6x7ldalv03xb01d8-libxext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Xrandr found
-- Checking for module 'xi>=1.5.0'
--   Found xi, version 1.8.2
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- X11 support enabled
-- Checking for module 'egl'
--   Found egl, version 1.5
-- Found EGL: /nix/store/mvhj7fm6bkmz6ismdp8vcmwn34w94b8n-libglvnd-1.7.0-dev/include
-- EGL OpenGL interface enabled
CMake Warning (dev) at /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:430 (message):
  The package name passed to find_package_handle_standard_args() (LIBUDEV)
  does not match the name of the calling package (Libudev).  This can lead to
  problems in calling code that expects find_package() result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  CMake/FindLibudev.cmake:25 (find_package_handle_standard_args)
  CMakeLists.txt:507 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found LIBUDEV: /nix/store/jmb7npbaakci23xwr58azqil5b7hv1gy-systemd-minimal-libs-257.9/lib/libudev.so
CMake Warning (dev) at /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:430 (message):
  The package name passed to find_package_handle_standard_args() (libevdev)
  does not match the name of the calling package (Libevdev).  This can lead
  to problems in calling code that expects find_package() result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  CMake/FindLibevdev.cmake:30 (find_package_handle_standard_args)
  CMakeLists.txt:508 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found libevdev: /nix/store/g5pbf8d2csl09a2lccw2l0957dpjnkz3-libevdev-1.13.4/lib/libevdev.so
-- libevdev/libudev found, enabling evdev controller backend
-- Using named pipes as controller inputs
-- Watching game memory for changes
-- Performing Test FLAG_C_CXX11
-- Performing Test FLAG_C_CXX11 - Failed
-- Performing Test FLAG_CXX_CXX11
-- Performing Test FLAG_CXX_CXX11 - Success
CMake Warning at CMakeLists.txt:561 (find_package):
  By not providing "Findfmt.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "fmt", but
  CMake did not find one.

  Could not find a package configuration file provided by "fmt" (requested
  version 6.0) with any of the following names:

    fmtConfig.cmake
    fmt-config.cmake

  Add the installation prefix of "fmt" to CMAKE_PREFIX_PATH or set "fmt_DIR"
  to a directory containing one of the above files.  If "fmt" provides a
  separate development package or SDK, be sure it has been installed.


-- Using static fmt from Externals
CMake Error at Externals/fmt/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/dw20422ghz0jzamcj27102fm7inw50ix-libretro-dolphin-0-unstable-2025-08-05.drv' failed with exit code 1;
       last 25 log lines:
       >   CMake did not find one.
       >
       >   Could not find a package configuration file provided by "fmt" (requested
       >   version 6.0) with any of the following names:
       >
       >     fmtConfig.cmake
       >     fmt-config.cmake
       >
       >   Add the installation prefix of "fmt" to CMAKE_PREFIX_PATH or set "fmt_DIR"
       >   to a directory containing one of the above files.  If "fmt" provides a
       >   separate development package or SDK, be sure it has been installed.
       >
       > 
       > -- Using static fmt from Externals
       > CMake Error at Externals/fmt/CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/dw20422ghz0jzamcj27102fm7inw50ix-libretro-dolphin-0-unstable-2025-08-05.drv
```
### Additional context

The error seems to be common among some other libretro cores

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0, NixOS, 25.05 (Warbler), 25.05.20251006.20c4598`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/d7s7pkgp0shkac0qwf2f9w956fi6rh1i-source`

### Notify maintainers

@aanderse
@edwtjo
@hrdinka
@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450196
