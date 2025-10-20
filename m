From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gt-0-unstable
Date: Mon, 20 Oct 2025 18:24:13 +0000
Message-ID: <453940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453940
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. nixos-rebuild switch

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/ry8dangs0qvjm0d7h0vqmccyhjppi888-gt-0-unstable-2022-05-08.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/27kmp93px7phjyrcp6d0502jnczi5xcx-source
       > source root is source/source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/share/doc/gt -DCMAKE_INSTALL_INFODIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08 -DBASH_COMPLETION_COMPLETIONSDIR=/nix/store/ckvkzlaj0qjkxi0wjcd8lzgb573m8bgv-gt-0-unstable-2022-05-08/share/bash-completions/completions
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
         nix log /nix/store/ry8dangs0qvjm0d7h0vqmccyhjppi888-gt-0-unstable-2022-05-08.drv
error: Cannot build '/nix/store/gzl6bdc2ryhn1lhb8zgifzj0r0az0lqz-gt-0-unstable-2022-05-08_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cqxvj6z1h81p3f9f070nyp210n5falbp-gt-0-unstable-2022-05-08_fish-completions
error: Cannot build '/nix/store/0biz3z61nfqvay7bzn8x6hdxwqzv1nbb-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9jvyhvmscf4igr2gycr1kvdzcsbnassa-man-paths
error: Cannot build '/nix/store/saq13da2184rw27ga08bhsgrfsvzka8h-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f2gmyvjaymdhah5a70ir1hvsv9909gif-system-path
error: Cannot build '/nix/store/s3ni94510g649c10qriyxba41zzp1189-nixos-system-nixos-25.11.20251019.5e2a59a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zm6mp72j7yl1hif97qbhf1b6bqihvibr-nixos-system-nixos-25.11.20251019.5e2a59a
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --impure --no-link' returned non-zero exit status 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/453940
