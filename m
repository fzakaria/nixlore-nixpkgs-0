From: "Nvim" <Nvim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: renderdoc
Date: Wed, 15 Oct 2025 19:26:42 +0000
Message-ID: <452356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452356
X-GitHub-Login: Nvim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- use `unstable` channel
- try adding `renderdoc` package to a devShell or system flake

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/yv4s4r2cq67n2braj5119l1hxp8jbp16-shiboken2-5.15.17.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17
       Last 25 log lines:
       > applying patch /nix/store/47v3jv3907pmkg219zw6fbg0nmwlw4da-shiboken2-clang-Suppress-class-scope-look-up-for-paramete.patch
       > patching file sources/shiboken2/ApiExtractor/abstractmetabuilder.cpp
       > patching file sources/shiboken2/ApiExtractor/abstractmetabuilder.h
       > patching file sources/shiboken2/ApiExtractor/abstractmetabuilder_p.h
       > applying patch /nix/store/h1gzzbnqdchgpsirhfwsrnggpphq1qzn-shiboken2-clang-Write-scope-resolution-for-all-parameters.patch
       > patching file sources/shiboken2/generator/generator.cpp
       > applying patch /nix/store/03lx5nbq5hjj3jzpqbc1cwbwsprydapn-dont_ignore_optional_modules.patch
       > patching file sources/cmake_helpers/helpers.cmake
       > Hunk #1 succeeded at 168 (offset 29 lines).
       > applying patch /nix/store/xysg7f127vhkbdnrld1nypl66w4zcpjj-Modify-sendCommand-signatures.patch
       > patching file sources/pyside2/PySide2/Qt3DCore/typesystem_3dcore.xml
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/share/doc/shiboken2 -DCMAKE_INSTALL_INFODIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7fxlws0y37zgmrca33400rkdypfk0jj9-shiboken2-5.15.17 -DBUILD_TESTS=OFF
       > CMake Error at CMakeLists.txt:3 (cmake_minimum_required):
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
         nix log /nix/store/yv4s4r2cq67n2braj5119l1hxp8jbp16-shiboken2-5.15.17.drv
error: Cannot build '/nix/store/3l9252jbx32zwpp893mykzpj7hv47sjj-renderdoc-1.40.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hk31d9ymq2fax2wrnlrrl6zv8j8bwcwc-renderdoc-1.40-dev
         /nix/store/qw5phnly2yiyvigyh44mh9z17h7n58cz-renderdoc-1.40-doc
         /nix/store/xjsfdz4c1z5r20b9gzyv3jc2935qxxw1-renderdoc-1.40
```
### Additional context

related to [445447](https://github.com/NixOS/nixpkgs/issues/445447), CMake < 3.5 isn't supported anymore

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1-zen1, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.0`
 - nixpkgs: `/nix/store/3mpwmcgcjld1jxr5r0allm3c0qkxvcfx-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452356
