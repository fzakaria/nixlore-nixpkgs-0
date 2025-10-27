From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyperscan
Date: Mon, 27 Oct 2025 00:22:53 +0000
Message-ID: <456044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456044
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A hyperscan

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310400033

### Relevant log output
```console
nix-build -A hyperscan
this derivation will be built:
  /nix/store/3vnb9749baxglz24vc0p5d44cpngardp-hyperscan-5.4.2.drv
building '/nix/store/3vnb9749baxglz24vc0p5d44cpngardp-hyperscan-5.4.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/362hprcqbr4a857qpsqvvcsm008nfg2k-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/share/doc/hyperscan -DCMAKE_INSTALL_INFODIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/6qwm90c10z55d2pgzk6yyygb478jlrgd-hyperscan-5.4.2-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2 -DBUILD_AVX512=ON -DFAT_RUNTIME=ON -DBUILD_SHARED_LIBS=ON
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/3vnb9749baxglz24vc0p5d44cpngardp-hyperscan-5.4.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6qwm90c10z55d2pgzk6yyygb478jlrgd-hyperscan-5.4.2-dev
         /nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/362hprcqbr4a857qpsqvvcsm008nfg2k-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/share/doc/hyperscan -DCMAKE_INSTALL_INFODIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/6qwm90c10z55d2pgzk6yyygb478jlrgd-hyperscan-5.4.2-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/rwbrcnk4jrjfwr61rk0qyn2nsizqp7n0-hyperscan-5.4.2 -DBUILD_AVX512=ON -DFAT_RUNTIME=ON -DBUILD_SHARED_LIBS=ON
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
       For full logs, run:
         nix log /nix/store/3vnb9749baxglz24vc0p5d44cpngardp-hyperscan-5.4.2.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456044
