From: "m-sz" <m-sz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cvc4
Date: Thu, 09 Oct 2025 12:51:26 +0000
Message-ID: <450272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450272
X-GitHub-Login: m-sz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-shell -p cvc4`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/309833343

### Relevant log output
```console
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/dbazdksv4dnq0qvq1s9px5k0hm6w29q1-cvc4-1.8.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8
       Last 25 log lines:
       > ./src/base/mktags: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
       > ./src/base/genheader.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/sh"
       > ./src/base/mktagheaders: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
       > ./src/base/gentags.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/sh"
       > ./src/theory/mktheorytraits: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
       > ./src/theory/mkrewriter: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
       > ./src/expr/mkkind: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
       > ./src/expr/mkmetakind: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
       > ./src/expr/mkexpr: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
       > ./src/api/python/genkinds.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python"
       > ./src/fix-install-headers.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
       > ./src/options/mkoptions.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python"
       > ./src/options/generate-toml-files.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash"
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Production -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/share/doc/cvc4 -DCMAKE_INSTALL_INFODIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/include -DCMAKE_INSTALL_SBINDIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/l22nl3kv5c1wg5b2p01bf01gm3d1vwqr-cvc4-1.8
       > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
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
```
### Additional context

Related to #445447

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0, NixOS, 25.11 (Xantusia), 25.11.20251007.c9b6fb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/npsan903n6s1f30nrip3fvqkmx8fxwgg-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450272
