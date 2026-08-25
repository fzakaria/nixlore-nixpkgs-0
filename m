From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: obs-studio-plugins.obs-shaderfilter
Date: Tue, 25 Aug 2026 05:16:24 +0000
Message-ID: <556310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556310
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Simply included `obs-studio-plugins.obs-shaderfilter` in `programs.obs-studio.plugins` after the latest `nixos-unstable` channel update

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343058104

### Relevant log output

```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/5cw3qw4bhcymn15467q8glbbczmwindm-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/share/doc/obs-shaderfilter -DCMAKE_INSTALL_INFODIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0/lib -DCMAKE_STRIP=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/ranlib -DCMAKE_AR=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/n3xdx2h0gm7wrzwcigr0lk1pwfdix16b-obs-shaderfilter-2.6.0 -DBUILD_OUT_OF_TREE=On
-- The C compiler identification is GNU 15.3.0
-- The CXX compiler identification is GNU 15.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found SIMDe: /nix/store/gxjv6bx7zjcr87rv23qqzsqn47g5ycvq-simde-0.8.2/include (found version "0.8.2")
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
CMake Warning (dev) at CMakeLists.txt:62 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at CMakeLists.txt:64 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Configuring done (4.9s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j24 SHELL=/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash
[ 50%] Building C object CMakeFiles/obs-shaderfilter.dir/obs-shaderfilter.c.o
/build/source/obs-shaderfilter.c: In function 'shader_filter_properties':
/build/source/obs-shaderfilter.c:2218:9: error: 'obs_properties_add_button' is deprecated [-Werror=deprecated-declarations]
 2218 |         obs_properties_add_button(props, "reload_effect", obs_module_text("ShaderFilter.ReloadEffect"),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/v3xi7xb3n38a48psm23lcf2nfyjk6jsk-obs-studio-32.2.1/include/obs/obs.h:35,
                 from /nix/store/v3xi7xb3n38a48psm23lcf2nfyjk6jsk-obs-studio-32.2.1/include/obs/obs-module.h:20,
                 from /build/source/obs-shaderfilter.c:4:
/nix/store/v3xi7xb3n38a48psm23lcf2nfyjk6jsk-obs-studio-32.2.1/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-shaderfilter.dir/build.make:79: CMakeFiles/obs-shaderfilter.dir/obs-shaderfilter.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-shaderfilter.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```

### Additional context

Encountered when attempting to update my system to the latest `nixos-unstable` push today

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.45, NixOS, 26.11 (Zokor), 26.11.20260822.2c423e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kiyo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kiyo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kiyo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kiyo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vnafrww9nnqb9y6p9m1nq5nmbafwm7db-lix-2.95.2/share`
 - nixpkgs: `/nix/store/d6mryll7gbj6hbczvyrvnflcyxxq11zn-source`

### Notify maintainers

@flexiondotorg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556310
