From: "Spatchy" <Spatchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nextcloud-client
Date: Thu, 23 Oct 2025 10:24:40 +0000
Message-ID: <454841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454841
X-GitHub-Login: Spatchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A nextcloud-client`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/310615122

### Relevant log output

```console
building the system configuration...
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
error: Cannot build '/nix/store/p2cjgi6wdmaqwwf8xi7ggdqm98n2dkzp-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n0s7hix96kcq28kahnbj2p72ck4vn2h9-system-path
error: Cannot build '/nix/store/gla9zmmvjd9224jq6lnvgm12j1b39iqd-nixos-system-Crane-25.11.20251022.01f116e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jca5nnxpaxzrzd37h96ygxmgw1pjqmg8-nixos-system-Crane-25.11.20251022.01f116e
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."Crane".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.4, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`


### Notify maintainers

@Kranzes @SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454841
