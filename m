From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: octoprint-pisupport
Date: Mon, 13 Oct 2025 18:27:29 +0000
Message-ID: <451743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451743
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I don't know how to build this plugin directly. I have this error while using `services.octoprint.enable = true`;

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
> Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/share/doc/vmcs_host_apps -DCMAKE_INSTALL_INFODIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/include -DCMAKE_INSTALL_SBINDIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16 -DARM64=ON -DVMCS_INSTALL_PREFIX=/nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16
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
         nix log /nix/store/r0dl0j9kjqy7x8wq1byfr7n8rbhyx9vf-libraspberrypi-0-unstable-2022-06-16.drv
unit-nftables.service> building '/nix/store/7fppr16lykci5zzzav7vgypz0spjv5k6-unit-nftables.service.drv'
error: Cannot build '/nix/store/fhidzcpam7cvzycpx8bnkmyjn0cirb8m-python3.13-OctoPrint-PiSupport-2023.10.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/07y958shyd38jdppf5jq2jmjw89s4i1a-python3.13-OctoPrint-PiSupport-2023.10.10-dist
         /nix/store/c60wbh9b1pm1g2j20f6h24i5ynsrgp1x-python3.13-OctoPrint-PiSupport-2023.10.10
error: Cannot build '/nix/store/nnnhxv5f4n10ifzdw0qbm9n0b5y57sq7-python3-3.13.7-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r5xkyfk7rrdyhq2vdlqa6k5hzg5npnxd-python3-3.13.7-env
error: Cannot build '/nix/store/yx26dxpzqxyfy682b7vxfvn12gmfrzph-unit-octoprint.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lyx5sf4z1ydgblc9ywbx3c1p9q6afa5n-unit-octoprint.service
error: Cannot build '/nix/store/wrkp7r68lxrq9ah99pxz3yrrlbzcrlgd-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ivyqckqhr80v0n9kh79gi8zq90kv35pp-system-units
error: Cannot build '/nix/store/c206s617vhvkr99g1fd6k2i56jci1pvp-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zmdgwk8dk3c8b39ghk3hffv2mws64zag-etc
error: Cannot build '/nix/store/8gc6p5i235h7svv2707mph0shwzc5awq-nixos-system-cade-25.11.20251012.cf3f5c4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nrvaq21g8b7yb1iygcgnw5dhl7bb5x8m-nixos-system-cade-25.11.20251012.cf3f5c4
┏━ 7 Errors:
 ⋮
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/07y958shyd38jdppf5jq2jmjw89s4i1a-python3.13-OctoPrint-PiSupport-2023.10.10-dist
┃          /nix/store/c60wbh9b1pm1g2j20f6h24i5ynsrgp1x-python3.13-OctoPrint-PiSupport-2023.10.10
┃ error: Cannot build '/nix/store/r0dl0j9kjqy7x8wq1byfr7n8rbhyx9vf-libraspberrypi-0-unstable-2022-06-16.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/63ycycvv3qwqis7ahss9prv41z6lpd4i-libraspberrypi-0-unstable-2022-06-16
┃        Last 18 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/f7v4lqdwvw0dy2k0lwzrymy4gyf07wr9-source
┃        > source root is source
┃        > Running phase: patchPhase
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_…
┃        > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
┃        >   Compatibility with CMake < 3.5 has been removed from CMake.
┃        >
┃        >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
┃        >   to tell CMake that the project requires at least <min> but has been updated
┃        >   to work with policies introduced by <max> or earlier.
┃        >
┃        >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
┃        >
┃        >
┃        > -- Configuring incomplete, errors occurred!
┃        For full logs, run:
┃          nix log /nix/store/r0dl0j9kjqy7x8wq1byfr7n8rbhyx9vf-libraspberrypi-0-unstable-2022-06-16.drv
```
### Additional context

I can't check hydra, I got a  `500 Internal Server Error`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.0`
 - nixpkgs: `/nix/store/ia767vb2nn493alklwkgyzwjwm0h2gyd-3mpwmcgcjld1jxr5r0allm3c0qkxvcfx-source`

### Notify maintainers

@WhittlesJr @gador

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451743
