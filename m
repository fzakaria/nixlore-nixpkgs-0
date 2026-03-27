From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: 2025.10.17 -> 2026.01.16
Date: Fri, 27 Mar 2026 19:45:47 +0000
Message-ID: <493132.c4144857059@nixpkgs.nixlore.dev>
In-Reply-To: <493132@nixpkgs.nixlore.dev>
References: <493132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493132#issuecomment-4144857059
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493132`
Commit: `2b2e87940874bd008640e3c5adbd5507efa3ef21`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- comaps

  :white_check_mark: 17 packages built:

- box2d
- cemu
- dartsim
- imgui
- imgui-file-dialog
- imgui-file-dialog.dev
- imgui.lib
- imnodes
- imnodes.dev
- implot
- nixpkgs-manual
- python313Packages.dartsim
- python314Packages.dartsim
- sony-headphones-client
- vcpkg
- vcpkg-tool
- vcpkg-tool-unwrapped

---

Error logs: `x86_64-linux`

comaps
<pre>cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/share/doc/omim -DCMAKE_INSTALL_INFODIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2/lib -DCMAKE_STRIP=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/aaj1l3y5rckkgkwwxmzyn3pd5cysnzfi-comaps-2025.11.07-2 -DWITH_SYSTEM_PROVIDED_3PARTY:BOOL=TRUE
-- Using compiler GNU 15.2.0
-- Using Unity Build with batch 24, use -DCMAKE_UNITY_BUILD=OFF to disable it.
-- Build type: Release
-- Using ld.gold
-- Found Qt version: 6.10.2
CMake Error at CMakeLists.txt:195 (find_package):
  Could not find a package configuration file provided by &quot;expat&quot; with any of
  the following names:

    expatConfig.cmake
    expat-config.cmake

  Add the installation prefix of &quot;expat&quot; to CMAKE_PREFIX_PATH or set
  &quot;expat_DIR&quot; to a directory containing one of the above files.  If &quot;expat&quot;
  provides a separate development package or SDK, be sure it has been
  installed.

-- Configuring incomplete, errors occurred!</pre>
