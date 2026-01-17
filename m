From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openturns
Date: Sat, 17 Jan 2026 13:01:55 +0000
Message-ID: <481019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481019
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Add `openturns` to your packages list, rebuild

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.openturns.x86_64-linux

### Relevant log output

```console
error: builder for '/nix/store/ws29jvhggja4n36sqyq5d53f8v8yiknd-openturns-1.25.1.drv' failed with exit code 1;
       last 25 log lines:
       >
       >     "/nix/store/0vqnbn6cr4qq4rb4r5r96pcajg4yf3dh-pagmo2-2.19.1/include"
       >
       >   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
       >
       >   * The path was deleted, renamed, or moved to another location.
       >
       >   * An install or uninstall procedure did not complete successfully.
       >
       >   * The installation package was faulty and references files it does not
       >   provide.
       >
       >
       > 
       > -- Generating done (1.7s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     SWIG_COMPILE_FLAGS
       >     USE_SPHINX
       >
       > 
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run 'nix log /nix/store/ws29jvhggja4n36sqyq5d53f8v8yiknd-openturns-1.25.1.drv'.
error: 1 dependencies of derivation '/nix/store/vvakam3q6bv8x9bw2kxkar2nvg0n3wmx-vtk-9.5.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4lcj7dl5k4iarv61wp68xxqb8383zrqx-freecad-1.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1kcpxll9z4cp28kgwmy3bxi6qrw0f7qs-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kilmspw5wmq0wr9gz8z15g7k6w8rizw0-freecad-1.0.2_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zzw482izra4l3q0zgz8fdxy0xy2ld1q0-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j5i48zsaf4cdy4k7j6721j7lcqlg3qzf-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qjx08k03kpgiwlcd7gca4z1jjixj3ixk-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qzw5gbi0ry1f7cb53bwpirninszggl6j-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l8krm97sm8hsx45qgxw19dbrzmg9m9fw-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z1z3ayw1friqfwxpw94kd22gp6gsya79-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9fxfxrbzkzs88sk4kxgjqpl3fblvbky0-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/913n7bjbadhpz35w2afcqbrf5k5v125j-nixos-system-NixMachine-25.11.20260113.2c3e5ec.drv' failed to build
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/66jnlvlhlm9pyyn6dcb89zwgwyans2f5-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3-zen1, NixOS, 25.11 (Xantusia), 25.11.20260112.1327e79`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/0q1kmfiv89x8p7rzh0lfq6y0g7svwycp-plasma-workspace-6.5.4/etc/xdg/nix/nix.conf:/nix/store/sxmd3z68iq281zrz93qwqsj112vlw9zf-kglobalacceld-6.5.4/etc/xdg/nix/nix.conf:/nix/store/5h940qxvbxir5iy5zx6xydqblmdh3zv2-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/nix/store/0q1kmfiv89x8p7rzh0lfq6y0g7svwycp-plasma-workspace-6.5.4/etc/xdg/nix/nix.conf:/nix/store/sxmd3z68iq281zrz93qwqsj112vlw9zf-kglobalacceld-6.5.4/etc/xdg/nix/nix.conf:/nix/store/5h940qxvbxir5iy5zx6xydqblmdh3zv2-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8qngi4l8i4m5zc12r8gr5qchzckf81d9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/66jnlvlhlm9pyyn6dcb89zwgwyans2f5-source`


### Notify maintainers

@gdinh 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481019
