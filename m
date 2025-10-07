From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lutris
Date: Tue, 07 Oct 2025 07:11:21 +0000
Message-ID: <449386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449386
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build *lutris*

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/ps5kfjcpxrn8dijd7vgybb9vydszlpbk-allegro-4.4.3.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1
       Last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/g1ikx6gfk3qf5fmgj593rvwblzmn3frj-allegro-4.4.3.1.tar.gz
       > source root is allegro-4.4.3.1
       > setting SOURCE_DATE_EPOCH to timestamp 1551663043 of file "allegro-4.4.3.1/language.dat"
       > Running phase: patchPhase
       > applying patch /nix/store/4k65bb1kygjmddbvl0rwgqcff1hzwrxm-nix-unstable-sandbox-fix.patch
       > patching file docs/CMakeLists.txt
       > applying patch /nix/store/7iylwh0i2daiin05nzl1pdn7l8h8x162-encoding.patch
       > patching file docs/src/allegro._tx
       > patch unexpectedly ends in middle of line
       > Hunk #1 succeeded at 23 with fuzz 1.
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/share/doc/ALLEGRO -DCMAKE_INSTALL_INFODIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ixmgzg7jwdvadfd4026pw6c6m7zfwwjz-allegro-4.4.3.1 -DCMAKE_SKIP_RPATH=ON
       > CMake Error at CMakeLists.txt:25 (cmake_minimum_required):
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
         nix log /nix/store/ps5kfjcpxrn8dijd7vgybb9vydszlpbk-allegro-4.4.3.1.drv
error: Cannot build '/nix/store/4dmxrlb4fr63rfaws2rz5214nibc51pz-lutris-0.5.19-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jnvjw04a6k6lbhkqni4phw6kj79rj4pi-lutris-0.5.19-fhsenv-rootfs
error: Cannot build '/nix/store/wxpd0ddvybyj0iq9ibz5sshp617p76h8-lutris-0.5.19-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gl1a5nbq3n32hp2yrjhkj8c5rsc0nx6l-lutris-0.5.19-bwrap
error: Cannot build '/nix/store/7hqbw331qv273mfqg7by19x5ha95bir1-lutris-0.5.19.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qs5hhgiipj91lmk7775fq4n42l6zaz8r-lutris-0.5.19
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449386
