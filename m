From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: abcde
Date: Fri, 10 Oct 2025 19:49:14 +0000
Message-ID: <450772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450772
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```bash
nix-build -A abcde
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309265736

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/6cjbhv0rrlvddw3nnpwpyfd4skfl81jb-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/share/doc/glyr -DCMAKE_INSTALL_INFODIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/include -DCMAKE_INSTALL_SBINDIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/7dxpb894jpbip974kjmzf6046ryylj9j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/7dxpb894jpbip974kjmzf6046ryylj9j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/7dxpb894jpbip974kjmzf6046ryylj9j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/hlcjczsbdvn2yj2cifb4rhpnb1qwix04-glyr-1.0.10
CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.11, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/450772
