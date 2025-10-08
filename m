From: "mscharley" <mscharley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bc-decaf
Date: Wed, 08 Oct 2025 22:20:41 +0000
Message-ID: <450092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450092
X-GitHub-Login: mscharley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to build `bc-decaf` from nixos-unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309554397

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/zfmrwwy3awdl339k898s27j3w1690r02-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/share/doc/DECAF -DCMAKE_INSTALL_INFODIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/include -DCMAKE_INSTALL_SBINDIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/n95fczdwhxcrhhc04d27g6vp59vmdlrb-bc-decaf-unstable-2022-07-20 -DENABLE_STATIC=NO -DENABLE_STRICT=NO
CMake Error at CMakeLists.txt:8 (cmake_minimum_required):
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
```
fetching path input 'path:/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mscharley/.config/nix/nix.conf:/nix/store/xkx19jibf87080zzjq5jh2298h50w7sj-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/g250vlv87qz4mapmappkm63qh0ygjwal-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/16nwcff119m2mrbgg80mnr44bs89jbkk-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/mscharley/.config/kdedefaults/nix/nix.conf:/nix/store/xkx19jibf87080zzjq5jh2298h50w7sj-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/g250vlv87qz4mapmappkm63qh0ygjwal-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/16nwcff119m2mrbgg80mnr44bs89jbkk-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/mscharley/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mscharley/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/mscharley/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mscharley/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mscharley/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/23a2fc0ha64j2ygaq8b9gaqc5sb0whf7-lix-2.93.3/share`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`
```
### Notify maintainers

@ThibaultLemaire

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450092
