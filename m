From: "slendidev" <slendidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reaper-sws-extension: Build fails with CMake >4
Date: Thu, 16 Oct 2025 14:23:32 +0000
Message-ID: <452617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452617
X-GitHub-Login: slendidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Package doesn't build.

### Steps to reproduce

1. Try and build the package.

### Expected behaviour

The package to build.

### Screenshots

_No response_

### Relevant log output
```console
-- Found WDL: /build/source/vendor/WDL
-- Found LICE: /build/source/vendor/WDL/WDL/lice
-- Found PNG: /build/source/vendor/WDL/WDL/libpng
-- Found ZLIB: /build/source/vendor/WDL/WDL/zlib
-- Found SWELL: /build/source/vendor/WDL/WDL/swell
-- Found JNetLib: /build/source/vendor/WDL/WDL/jnetlib
CMake Error at vendor/taglib/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
```
### Additional context

_No response_

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 6.16.5-asahi, NixOS, 25.11 (Xantusia), 25.11.20250929.870c04f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250928-f31e8e2
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lain/.config/nix/nix.conf:/nix/store/ghi2vyd3006ab1ac15dckwrr7xkslj26-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/5gvs744jhswgm5m74628ybzsd4r58zl2-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/df5m31rsqkyprqdgknljkz5cb0axidim-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/lain/.config/kdedefaults/nix/nix.conf:/nix/store/ghi2vyd3006ab1ac15dckwrr7xkslj26-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/5gvs744jhswgm5m74628ybzsd4r58zl2-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/df5m31rsqkyprqdgknljkz5cb0axidim-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/lain/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lain/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lain/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lain/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mvk5dv8x69w24g4fa8h46anr5hx0xzks-lix-2.94.0-dev-pre20250928-f31e8e2/share`
 - nixpkgs: `/nix/store/k24cgnqwmqw0yw180v6w2rwadlwqi475-source`

### Notify maintainers

@pancaek

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452617
