From: "RealFX-Code" <RealFX-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: floorp
Date: Thu, 27 Nov 2025 13:15:18 +0000
Message-ID: <465600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465600
X-GitHub-Login: RealFX-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Floorp is broken at the moment due to a wrong hash.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
unpacking 1 channels...
unpacking 1 channels...
building the system configuration...
error: hash mismatch in fixed-output derivation '/nix/store/kvqqqjbwwvkrr7mg5r1xi74mi4hh2qar-floorp-linux-x86_64.tar.xz.drv':
        likely URL: https://github.com/Floorp-Projects/Floorp/releases/download/v12.6.0/floorp-linux-x86_64.tar.xz
         specified: sha256-4UEp2ujPxe608bDCW9PbSA2sxdP8ifYwhABmHxLukdA=
            got:    sha256-51tgjjklC8B0g7wnNS3HhnXg08MZRXTmuWfFXy9EZ6E=
error: 1 dependencies of derivation '/nix/store/lnfrzzshh00w93vawvflnjqnx5lixq72-floorp-bin-unwrapped-12.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kkrmidimpywwvrzw1aaiah62nknls5zm-floorp-bin-12.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xwv5rd7dh0x768x49c2k20g6w8lp4kjn-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kv651gp53q3mbjsdgg1l55mmd96nvrdl-floorp-bin-12.6.0_fish-completions.drv' failed to build
...
```

### Additional context

_No response_

### System metadata


nixos-config on  master [!] took 30s 
❯ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leah/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leah/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leah/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leah/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i6lm069c9din9v4ry6szspx5zrn0qzhv-lix-2.93.3/share`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`

### Notify maintainers

@christoph-heiss 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465600
