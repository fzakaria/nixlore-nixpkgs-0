From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nextcloud-client
Date: Thu, 23 Oct 2025 08:47:17 +0000
Message-ID: <454824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454824
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. `nix-build -A nextcloud-client`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/310517184

### Relevant log output

```console
error: builder for '/nix/store/bb5xjxgcpq8iv094f0zzgn4glw3kai77-nextcloud-client-3.17.2.drv' failed with exit code 1;
       last 25 log lines:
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
```

### Additional context

Related

https://github.com/NixOS/nixpkgs/issues/454746
https://github.com/NixOS/nixpkgs/issues/454777
https://github.com/NixOS/nixpkgs/issues/454784
https://github.com/NixOS/nixpkgs/issues/454783
https://github.com/NixOS/nixpkgs/issues/454802
https://github.com/NixOS/nixpkgs/issues/454439

Root cause is likely https://github.com/NixOS/nixpkgs/pull/449572

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source`



### Notify maintainers

@kranzes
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
GitHub: https://github.com/NixOS/nixpkgs/issues/454824
