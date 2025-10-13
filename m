From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rtrlib
Date: Mon, 13 Oct 2025 15:24:40 +0000
Message-ID: <451704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451704
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build rtrlib

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/rm1f101naj6jk518p4ppvjyh85403r6b-rtrlib-0.8.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/share/doc/rtrlib -DCMAKE_INSTALL_INFODIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3cjpmpws7d9n59sc7y86d40s49af222v-rtrlib-0.8.0
       > CMake Warning (dev) at CMakeLists.txt:1 (project):
       >   cmake_minimum_required() should be called prior to this top-level project()
       >   call.  Please see the cmake-commands(7) manual for usage documentation of
       >   both commands.
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > -- The C compiler identification is GNU 14.3.0
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > CMake Error at CMakeLists.txt:5 (cmake_minimum_required):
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
       For full logs, run 'nix log /nix/store/rm1f101naj6jk518p4ppvjyh85403r6b-rtrlib-0.8.0.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20250928.e9f00bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lillecarl/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lillecarl/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/lillecarl/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lillecarl/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lillecarl/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/23a2fc0ha64j2ygaq8b9gaqc5sb0whf7-lix-2.93.3/share`
 - nixpkgs: `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source`

### Notify maintainers

#445447 @Anillc @woffs @thillux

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451704
