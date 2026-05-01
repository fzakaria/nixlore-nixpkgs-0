From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: grocy
Date: Fri, 01 May 2026 14:53:14 +0000
Message-ID: <515499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515499
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

```console
❯ nix build github:NixOs/nixpkgs/nixos-25.11#grocy
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327770874

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/pc9vx10pp37saj8vv184s3rkyvjyclzn-grocy-composer-vendor-4.6.0.drv':
           likely URL: (unknown)
            specified: sha256-3f7me/YG2lt7fhkgXO1+0SXO+1IK+Fdb3/gywWyaxVg=
                  got: sha256-QqG8+LMDrZz8CexmfDK18TWvdQCR9N7oJLjzcCQkzmA=
        expected path: /nix/store/fyi7pzq2a8jb70b5c1qvy2x0220v6m6w-grocy-composer-vendor-4.6.0
             got path: /nix/store/s0w3zv1hgbipcbhwd76n368w0gzz5a1x-grocy-composer-vendor-4.6.0
error: 1 dependencies of derivation '/nix/store/xpjlky51zq5h3vq24y7ii9bpi3gih7l8-grocy-4.6.0.drv' failed to build
```

### Additional context

Doesn't happen with `nixos-unstable`, something in 25.11 is changing the hash.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.20260417.c7f4703`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jalil/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jalil/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/jalil/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jalil/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jalil/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jd0ybmdzi1vg721zrrzr4s8i8kgk2as1-lix-2.94.1/share`
 - nixpkgs: `/nix/store/a5aidy9jhg4zgkglc3w49klammcp62wy-source`

### Notify maintainers

@diogotcorreia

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515499
