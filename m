From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fceux-qt6
Date: Sun, 13 Sep 2026 23:35:18 +0000
Message-ID: <563038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563038
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A fceux-qt6

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345088374

### Relevant log output
```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/a2f1dypx8l0qrj55w02ys5q1yxp385y4-source
source root is source
Running phase: patchPhase
applying patch /nix/store/z861awk8qmikbvcmbl597anmxgvg0vmg-0001-cmake-fix-qt6-build-on-linux.patch
patching file src/CMakeLists.txt
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./attic/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./attic/config.guess
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/share/doc/fceux -DCMAKE_INSTALL_INFODIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/include -DCMAKE_INSTALL_SBINDIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13/lib -DCMAKE_STRIP=/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/ranlib -DCMAKE_AR=/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/pbhbwpqhn6s66sm3nvskam17hwr2xrn6-fceux-2.6.6-unstable-2026-04-13 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/4xh0lwhdza9phcjnshgrzp0ljz8rir3j-qttools-6.11.2
[33mCMake Warning (deprecated) at CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.
[0m
-- The C compiler identification is GNU 15.3.0
-- The CXX compiler identification is GNU 15.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Attempting to determine Qt Version...
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found Qt Version: 6.11.2
-- GUI Frontend: Qt6
-- Found OpenGL: /nix/store/jvq8nlprvmwi0qpk46iay198qzcav962-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/gj5v2ghs5pcx3h43sh3a6zrspiixl97i-vulkan-headers-1.4.357.0/include
-- Qt6 Help Module Found
-- Qt6 Network Module Found
-- Qt6 Qml Module Found
-- Qt6 UiTools Module Found
-- OpenGL preference: LEGACY
-- Found PkgConfig: /nix/store/29d1c5xk6w3rwl7yvdfwl90whslv5h54-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
[31mCMake Error at /nix/store/c3bm9h7k398cmg00d4rss6hcxkl2zbl2-cmake-4.4.2/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find OpenGL (missing: OPENGL_opengl_LIBRARY OPENGL_glx_LIBRARY)
Call Stack (most recent call first):
  /nix/store/c3bm9h7k398cmg00d4rss6hcxkl2zbl2-cmake-4.4.2/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/c3bm9h7k398cmg00d4rss6hcxkl2zbl2-cmake-4.4.2/share/cmake-4.4/Modules/FindOpenGL.cmake:682 (find_package_handle_standard_args)
  src/CMakeLists.txt:168 (find_package)

[0m
-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

@kuflierl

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563038
