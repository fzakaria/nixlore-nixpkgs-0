From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: amiberry
Date: Mon, 27 Oct 2025 07:47:36 +0000
Message-ID: <456111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456111
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A amiberry

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310363761

### Relevant log output
```console
nix-build -A amiberry
these 2 derivations will be built:
  /nix/store/cpy6b0v8r05w7lghv14i3md2i483mr8d-amiberry.desktop.drv
  /nix/store/9jkfs9qr505z78l343rwkkw6v440l3mq-amiberry-5.7.4.drv
these 3 paths will be fetched (5.95 MiB download, 45.29 MiB unpacked):
  /nix/store/wl15ygizwsv43fxv4kw8s6z76270ndas-libmpg123-1.33.3-dev
  /nix/store/qd3a51dls9r0si3cq9qzh32ynagb2y9k-portmidi-2.0.6
  /nix/store/nfn5ykdr4lipg34kc1k8zcgqpzb9gdnv-source
copying path '/nix/store/nfn5ykdr4lipg34kc1k8zcgqpzb9gdnv-source' from 'https://cache.nixos.org'...
copying path '/nix/store/wl15ygizwsv43fxv4kw8s6z76270ndas-libmpg123-1.33.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qd3a51dls9r0si3cq9qzh32ynagb2y9k-portmidi-2.0.6' from 'https://cache.nixos.org'...
building '/nix/store/cpy6b0v8r05w7lghv14i3md2i483mr8d-amiberry.desktop.drv'...
building '/nix/store/9jkfs9qr505z78l343rwkkw6v440l3mq-amiberry-5.7.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/nfn5ykdr4lipg34kc1k8zcgqpzb9gdnv-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/share/doc/amiberry -DCMAKE_INSTALL_INFODIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc
-- Target architecture: x86_64
-- Found SDL2_image: /nix/store/b65d06p4vxnyksdp0qjpjzz55l7zzkh1-SDL2_image-2.8.8/lib/libSDL2_image.so
-- Found SDL2_ttf: /nix/store/3rj5y2589i37w90hkym2bc002xh3520q-SDL2_ttf-2.24.0/include/SDL2 (found version "2.24.0")
-- Found FLAC: /nix/store/wm4wszk9k1jsk0v1hx08scp9lkar231i-flac-1.5.0/lib/libFLAC.so
-- Found mpg123: /nix/store/4289fvlrw98mni47sncsj42cj8qzy2dz-libmpg123-1.33.3/lib/libmpg123.so
-- Found ZLIB: /nix/store/z55x0q74zldi64iwamqf8wgrm2iza5rk-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found PNG: /nix/store/x23lssxwyj35r3d3y1x12bs3xgg84jz5-libpng-apng-1.6.50/lib/libpng.so (found version "1.6.50")
CMake Error at external/capsimage/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/9jkfs9qr505z78l343rwkkw6v440l3mq-amiberry-5.7.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/sg2k3jv2dj33rpg58x5pq743zqd7w673-amiberry-5.7.4
       Last 25 log lines:
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > -- The ASM compiler identification is GNU
       > -- Found assembler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc
       > -- Target architecture: x86_64
       > -- Found SDL2_image: /nix/store/b65d06p4vxnyksdp0qjpjzz55l7zzkh1-SDL2_image-2.8.8/lib/libSDL2_image.so
       > -- Found SDL2_ttf: /nix/store/3rj5y2589i37w90hkym2bc002xh3520q-SDL2_ttf-2.24.0/include/SDL2 (found version "2.24.0")
       > -- Found FLAC: /nix/store/wm4wszk9k1jsk0v1hx08scp9lkar231i-flac-1.5.0/lib/libFLAC.so
       > -- Found mpg123: /nix/store/4289fvlrw98mni47sncsj42cj8qzy2dz-libmpg123-1.33.3/lib/libmpg123.so
       > -- Found ZLIB: /nix/store/z55x0q74zldi64iwamqf8wgrm2iza5rk-zlib-1.3.1/lib/libz.so (found version "1.3.1")
       > -- Found PNG: /nix/store/x23lssxwyj35r3d3y1x12bs3xgg84jz5-libpng-apng-1.6.50/lib/libpng.so (found version "1.6.50")
       > CMake Error at external/capsimage/CMakeLists.txt:1 (cmake_minimum_required):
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
         nix log /nix/store/9jkfs9qr505z78l343rwkkw6v440l3mq-amiberry-5.7.4.drv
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
GitHub: https://github.com/NixOS/nixpkgs/issues/456111
