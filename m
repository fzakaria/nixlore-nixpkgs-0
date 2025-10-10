From: "MaximilianCF" <MaximilianCF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: SOCI
Date: Fri, 10 Oct 2025 11:07:14 +0000
Message-ID: <450650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450650
X-GitHub-Login: MaximilianCF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build failure: soci

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/8gb5aph9pffjk5jha0g61insvkk3l7y5-soci-4.0.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2
       Last 20 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/d87m3ya77vwgh0z0yspa53f732qi39lr-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/h0y6rjwxrh458clrgrvnsd8qs9vpqf35-fix-backend-search-path.patch
       > patching file src/core/soci_backends_config.h.in
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/share/doc/SOCI -DCMAKE_INSTALL_INFODIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xrvv8f4y3qp8mvzp6nwwl5cmb37qvjn6-soci-4.0.2 -DSOCI_STATIC=OFF -DCMAKE_CXX_STANDARD=11 -DSOCI_TESTS=off
       > CMake Error at CMakeLists.txt:13 (cmake_minimum_required):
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

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1, NixOS, 25.11 (Xantusia), 25.11.20251007.c9b6fb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05, nixpkgs-unstable"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/450650
