From: "VaultSoldier" <VaultSoldier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nextcloud-client
Date: Thu, 23 Oct 2025 13:08:19 +0000
Message-ID: <454890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454890
X-GitHub-Login: VaultSoldier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Rebuild system

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/gcc-7/nextcloud-client.x86_64-linux/all

### Relevant log output

```console
[12/38/182 built, 16/30/153 copied (424.0/3046.0 MiB), 138.9/612.9 MiB DL] building Sentry-5.1.1 (fix
error: Cannot build '/nix/store/bb5xjxgcpq8iv094f0zzgn4glw3kai77-nextcloud-client-3.17.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rja3y82rkg14kf3vdkxb1akdla9341kp-nextcloud-client-3.17.2
         /nix/store/x3pxj6w295693kl1h8yy0fvrpxf76mag-nextcloud-client-3.17.2-dev
       Last 25 log lines:
       > -- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
       > -- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
       > -- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
       > -- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
       > -- Performing Test COMPILER_HAS_DEPRECATED_ATTR
       > -- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
       > list of plugins suffix;cfapi;xattr
       > discovery suffix
       > /build/source/src/libsync/vfs/suffix
       > /build/source/src/libsync/vfs/suffix suffix
       > -- Added vfsPlugin without tests: suffix
       > discovery cfapi
       > /build/source/src/libsync/vfs/cfapi
       > /build/source/src/libsync/vfs/cfapi cfapi
       > -- Added vfsPlugin without tests: cfapi
       > discovery xattr
       > /build/source/src/libsync/vfs/xattr
       > /build/source/src/libsync/vfs/xattr xattr
       > -- Added vfsPlugin without tests: xattr
       > CMake Error at src/gui/CMakeLists.txt:10 (message):
       >   Could not find GuiPrivate component of Qt.  It might be shipped as a
       >   separate package, please check that.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/bb5xjxgcpq8iv094f0zzgn4glw3kai77-nextcloud-client-3.17.2.drv
error: Cannot build '/nix/store/v9ksvhwbs806ngyr445i6zif3rgyaig2-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fy7wig33av8h7d25r9gqzrli71z8l1sz-system-path
error: Cannot build '/nix/store/34p051vg3296gsn6m80rrly0s371ll2w-nixos-system-nixos-25.11.20251022.01f116e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nrryamq5py7z0k0z63z4xya6m8v362p7-nixos-system-nixos-25.11.20251022.01f116e
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."laptop".config.system.build.toplevel' --cores 8 --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05, nixos-unstable, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers

@Kranzes 
@SuperSandro2000 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454890
