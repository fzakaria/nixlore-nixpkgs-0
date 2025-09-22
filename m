From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nzp-fteqw
Date: Mon, 22 Sep 2025 11:26:29 +0000
Message-ID: <445198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445198
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Set nzportable to install, run nixos switch, build fails.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/c1bn76bqq0birp00811yljis29wswrwp-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_T>
CMake Deprecation Warning at CMakeLists.txt:6 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using LTO.
-- Found ZLIB: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found BZip2: /nix/store/x1nn5jrx1im7wmmn1xmpjvyf072s5k75-bzip2-1.0.8/lib/libbz2.so (found version "1.0.8")
-- Looking for BZ2_bzCompressInit
-- Looking for BZ2_bzCompressInit - found
-- Found OpenGL: /nix/store/pgxicv9xgn7y4wlamnlwzh2frlcfi2f5-libglvnd-1.7.0/lib/libOpenGL.so
-- Found JPEG: /nix/store/ld48pvj263k06rvljmh8la69ghh11yy0-libjpeg-turbo-3.1.1/lib/libjpeg.so (found version "62")
-- Found PkgConfig: /nix/store/05h9vfzhqf7l6w1xczixici2ldw9y788-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found DBus1: /nix/store/wmaqf8a3d2hzljx92sckpa4ivzqh5dcm-dbus-1.14.10-lib/lib/libdbus-1.so
-- Found PNG: /nix/store/acdymp33g8mgllql8s80li89fafakjam-libpng-apng-1.6.49/lib/libpng.so (found version "1.6.49")
-- Found Freetype: /nix/store/95gvjj2dq0fn7x95zppnkpbril4djmnn-freetype-2.13.3/lib/libfreetype.so (found version "2.13.3")
...skipping...
[56/341] Building C object CMakeFiles/fteqw.dir/engine/common/net_ssl_gnutls.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[57/341] Building C object CMakeFiles/fteqw.dir/engine/client/snd_pulse.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[58/341] Building C object CMakeFiles/fteqcc.dir/engine/qclib/qcc_pr_comp.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[59/341] Building C object CMakeFiles/fteqw.dir/engine/client/snd_sdl.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[60/341] Building C object CMakeFiles/fteqw.dir/engine/client/cd_linux.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[61/341] Building C object CMakeFiles/fteqw.dir/engine/gl/gl_videgl.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[62/341] Building C object CMakeFiles/fteqw.dir/engine/gl/gl_vidlinuxglx.c.o
FAILED: [code=1] CMakeFiles/fteqw.dir/engine/gl/gl_vidlinuxglx.c.o
/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/gcc -DAUDIO_ALSA -DAUDIO_PULSE -DAVAIL_BZLIB -DBZLIB_STATIC -DCONFIG_FILE_NAME=/nix/store/>
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
In file included from /build/source/engine/vk/vkrenderer.h:31,
                 from /build/source/engine/gl/gl_vidlinuxglx.c:70:
/nix/store/kqr3scfsa4gcizp8c5852x8dq1b2mbd6-vulkan-headers-1.4.321.0/include/vulkan/vulkan.h:52:10: fatal error: xcb/xcb.h: No such file or directory
   52 | #include <xcb/xcb.h>
      |          ^~~~~~~~~~~
compilation terminated.
[63/341] Building C object CMakeFiles/fteqw.dir/engine/gl/gl_vidwayland.c.o
FAILED: [code=1] CMakeFiles/fteqw.dir/engine/gl/gl_vidwayland.c.o
/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/gcc -DAUDIO_ALSA -DAUDIO_PULSE -DAVAIL_BZLIB -DBZLIB_STATIC -DCONFIG_FILE_NAME=/nix/store/>
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
In file included from /build/source/engine/vk/vkrenderer.h:31,
                 from /build/source/engine/gl/gl_vidwayland.c:35:
/nix/store/kqr3scfsa4gcizp8c5852x8dq1b2mbd6-vulkan-headers-1.4.321.0/include/vulkan/vulkan.h:52:10: fatal error: xcb/xcb.h: No such file or directory
   52 | #include <xcb/xcb.h>
      |          ^~~~~~~~~~~
compilation terminated.
[64/341] Building C object CMakeFiles/fteqw.dir/engine/common/json.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[65/341] Building C object CMakeFiles/fteqw.dir/engine/common/com_bih.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[66/341] Building C object CMakeFiles/fteqw.dir/engine/common/cmd.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[67/341] Building C object CMakeFiles/fteqw.dir/engine/common/common.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[68/341] Building C object CMakeFiles/fteqw.dir/engine/common/com_mesh.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[69/341] Building CXX object CMakeFiles/plug_bullet.dir/plugins/bullet/bulletplug.cpp.o
ninja: build stopped: subcommand failed.
```
### Additional context

This package used to build until couple weeks ago, then suddenly it stopped building and gives this error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250919.8eaee11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/081zspnjiwbq85jqhx89gkk2nbyrfg3y-source`

### Notify maintainers

@pluiedev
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
GitHub: https://github.com/NixOS/nixpkgs/issues/445198
