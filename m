From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lmms
Date: Fri, 07 Nov 2025 14:15:17 +0000
Message-ID: <459469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459469
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build lmms

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/311797382

### Relevant log output
```console
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/share/doc/lmms -DCMAKE_INSTALL_INFODIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2 -DWANT_QT5=ON
CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
### Additional context

Relates to https://github.com/NixOS/nixpkgs/issues/445447

### System metadata

flake ae814fd3904b621d8ab97418f1d0f2eb0d3716f4

### Notify maintainers

@lukateras @Rampoina @sternenseemann (last 3 editors of the file since it contains no maintainers)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/459469
