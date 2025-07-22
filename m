From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: simplex-chat-desktop
Date: Tue, 22 Jul 2025 08:44:28 +0000
Message-ID: <427388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427388
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I did a system update and rebuild to the latest version.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/303222556

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/phd4zz5pq9x9f73rv6cga9x5hwpav75s-simplex-desktop-x86_64.AppImage.drv':
         specified: sha256-QTq2hBuFfuCvQ9EDcSW5M7bpkBvhYjYXCkKaRqLyblg=
            got:    sha256-DxOq0pimXxvXDi65Hryp7Fv++M6a+V1qYyDSSEgttQs=
error: 1 dependencies of derivation '/nix/store/ivzzxka8m7r2svnqlv8iq94jmz96ih01-simplex-chat-desktop-6.4.0-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3kgprcyrv8qlyl25ql1v94q09v45yzp3-simplex-chat-desktop-6.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a5zaqyvkysm7rl508iddnml18xj55irx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/28x3229a9zaqc5vs34dj2nrzp0dab0fm-nixos-system-nixos-25.11.20250719.c87b95e.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/bs/.config/nixos-config#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

It is a hash mismatch.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.38, NixOS, 25.11 (Xantusia), 25.11.20250716.6e98748`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source`

### Notify maintainers

@TerryGarcia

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427388
