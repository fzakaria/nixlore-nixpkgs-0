From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: actiona: CMake Error at actiontools/CMakeLists.txt -- cannot install
Date: Sat, 15 Nov 2025 19:54:10 +0000
Message-ID: <462027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462027
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I try to install actiona, I get a build error that prevents the transaction from completing.



### Steps to reproduce

Add `actiona` do your configuration.nix, target the nixpkgs unstable channel, and trigger a rebuild

### Expected behaviour

I expect the build to complete without errors

### Screenshots

_No response_

### Relevant log output

```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kpxnsfaqcaczrp8vc5bl1mfw8hvv9gkv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/b2hb30snn5vxk0qj2hs1clpk2bzlbw2q-disable-tts.patch
patching file actexec/CMakeLists.txt
patching file actiona/CMakeLists.txt
patching file actions/system/CMakeLists.txt
patching file actions/system/src/actionpacksystem.hpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./actiona/src/3rdparty/breakpad/autotools/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./actiona/src/3rdparty/breakpad/autotools/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/share/doc/actiona -DCMAKE_INSTALL_INFODIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1/lib -DCMAKE_STRIP=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xcxcgnbnfgsflnqsvqn17l9fi2yhqshn-actiona-3.11.1 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/r1vb0dkjj2bj5y63a2ycyyrk9bh4q38x-qttools-6.10.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/lgrb82lslvxgcv01dvxxqx6cjc3l3qdy-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/rihwzzvwj3p26wvfrjnw1f4nb4h3m001-vulkan-headers-1.4.328.0/include
-- Found PkgConfig: /nix/store/jdphp8w273n02mxi9gdpdyy0qqsha70r-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for one of the modules 'xtst'
-- Found OpenCV: / (found version "4.12.0") found components: core imgproc
-- Checking for one of the modules 'libnotify'
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for one of the modules 'x11'
-- Checking for one of the modules 'bluez'
-- Checking for one of the modules 'libudev'
Package libcap was not found in the pkg-config search path.
Perhaps you should add the directory containing `libcap.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libcap', required by 'libudev', not found
Package libcap was not found in the pkg-config search path.
Perhaps you should add the directory containing `libcap.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libcap', required by 'libudev', not found
Package libcap was not found in the pkg-config search path.
Perhaps you should add the directory containing `libcap.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libcap', required by 'libudev', not found
Package libcap was not found in the pkg-config search path.
Perhaps you should add the directory containing `libcap.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libcap', required by 'libudev', not found
-- Configuring done (3.8s)
[31mCMake Error at actiontools/CMakeLists.txt:329 (target_link_libraries):
  Target "actiontools" links to:

    Qt6::QmlPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.


[0m
-- Generating done (0.3s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    QT_OPTIONAL_TOOLS_PATH

[0m
[0mCMake Generate step failed.  Build files cannot be regenerated correctly.[0m
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251108.b6a8526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/abenbow/.config/nix/nix.conf:/nix/store/bnjmz1w4ziiyq2pj0hkbbrz3cgcr876v-plasma-workspace-6.5.2/etc/xdg/nix/nix.conf:/nix/store/563g3fbz5yay284xf1gc3yj7shd68w0k-kglobalacceld-6.5.2/etc/xdg/nix/nix.conf:/nix/store/gfhkwfgxpq392z8dc00kbpvd6kmsbikq-baloo-6.19.0/etc/xdg/nix/nix.conf:/home/abenbow/.config/kdedefaults/nix/nix.conf:/nix/store/bnjmz1w4ziiyq2pj0hkbbrz3cgcr876v-plasma-workspace-6.5.2/etc/xdg/nix/nix.conf:/nix/store/563g3fbz5yay284xf1gc3yj7shd68w0k-kglobalacceld-6.5.2/etc/xdg/nix/nix.conf:/nix/store/gfhkwfgxpq392z8dc00kbpvd6kmsbikq-baloo-6.19.0/etc/xdg/nix/nix.conf:/home/abenbow/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/abenbow/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/abenbow/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/abenbow/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/abenbow/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jsm35mkk7kp6yd268rfwhp4f1bs0h397-lix-2.93.3/share`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/abenbow/.nix-defexpr/channels/nixpkgs`


### Notify maintainers

@TomaSajt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462027
