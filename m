From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clipper
Date: Fri, 10 Oct 2025 19:01:00 +0000
Message-ID: <450757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450757
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -E 'with import <nixos> {}; pkgs.clipper'`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308809894

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/rl6hj462h5lbdg0cdypqsn51gdp2b0pi-clipper_ver6.4.2.zip
source root is cpp
setting SOURCE_DATE_EPOCH to timestamp 1488194298 of file "cpp/clipper.hpp"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/share/doc/polyclipping -DCMAKE_INSTALL_INFODIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/kqx62wd96x6r91n3dff8mbf4r3fg3sms-Clipper-6.4.2
CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
### Additional context

Dependency for Fritzing.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-rc7, NixOS, 25.11 (Xantusia), 25.11pre870157.7df7ff7d8e00`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"lanzaboote, nixos"`
 - nixpkgs: `/nix/store/qhpqw694xpsjp5is8vrmlk1674sk8d5n-nixos/nixos`

### Notify maintainers

@mpickering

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450757
