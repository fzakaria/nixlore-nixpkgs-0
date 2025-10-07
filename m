From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: piper-tts
Date: Tue, 07 Oct 2025 18:19:21 +0000
Message-ID: <449596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449596
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Attempt to rebuild a nixos install, or grab piper-tts through nix-shell.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/share/doc/ucd-tools -DCMAKE_INSTALL_INFODIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/include -DCMAKE_INSTALL_SBINDIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/bfxy1xmmf36ijdz47s14yh6w94v9gxp9-ucd-tools-1.52.0.1-unstable-2025-09-09
CMake Warning (dev) in CMakeLists.txt:
  No project() command is present.  The top-level CMakeLists.txt file must
  contain a literal, direct call to the project() command.  Add a line of
  code such as

    project(ProjectName)

  near the top of the file, but after cmake_minimum_required().

  CMake is pretending there is a "project(Project)" command on the first
  line.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) in CMakeLists.txt:
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
copying path '/nix/store/j55smispz58abd452b11nsmv8sxivgxh-python3.13-pytest-mpl-0.17.0' from 'https://cache.nixos.org'...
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
copying path '/nix/store/dhl19qwp4rjis7az7m7pj8ivl4jy1fgb-arrow-cpp-20.0.0' from 'https://cache.nixos.org'...
CMake Error in CMakeLists.txt:
  No cmake_minimum_required command is present.  A line of code such as

    cmake_minimum_required(VERSION 4.1)

  should be added at the top of the file.  The version specified may be lower
  if you wish to support older CMake versions for this project.  For more
  information run "cmake --help-policy CMP0000".


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/b2khi7rpavxksayac5hriyn7xijgq8n3-ucd-tools-1.52.0.1-unstable-2025-09-09.drv' failed with exit code 1;
       last 25 log lines:
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > -- The C compiler identification is GNU 14.3.0
       > -- The CXX compiler identification is GNU 14.3.0
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > CMake Error in CMakeLists.txt:
       >   No cmake_minimum_required command is present.  A line of code such as
       >
       >     cmake_minimum_required(VERSION 4.1)
       >
       >   should be added at the top of the file.  The version specified may be lower
       >   if you wish to support older CMake versions for this project.  For more
       >   information run "cmake --help-policy CMP0000".
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix-store -l /nix/store/b2khi7rpavxksayac5hriyn7xijgq8n3-ucd-tools-1.52.0.1-unstable-2025-09-09.drv
error: 1 dependencies of derivation '/nix/store/pf0bfrby09rc167y1hpnv2b06vr91na7-piper-tts-1.3.0.drv' failed to build
```

### Additional context

Related to the bump in cmake version https://github.com/NixOS/nixpkgs/issues/445447

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11pre870157.7df7ff7d8e00`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9kxrhb4z6dw903jxx1r8mgj95lfa86f0-nixos/nixos`


### Notify maintainers

@mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449596
