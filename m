From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/build-vm: missing store path in result
Date: Sat, 28 Feb 2026 14:14:11 +0000
Message-ID: <495214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495214
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Unable to build vm, errors out with "No such file or directory" on the `nixos-disk-image` derivation

### Steps to reproduce

1) Build a VM derivation, ie. `github:spacebarchat/server#nixosConfigurations.testVm.config.system.build.vm`
2) Observe `qemu-system-x86_64: -drive cache=writeback,file=/mnt/home/Rory/git/spacebar/server-master/sbtest.qcow2,id=drive1,if=none,index=1,werror=report: Could not open backing file: Could not open '/nix/store/prad4vz0ri7wkri1m8cw9pwwcmgbqkiw-nixos-disk-image/nixos.qcow2': No such file or directory`

### Expected behaviour

VM starts

### Screenshots

_No response_

### Relevant log output

```console
qemu-system-x86_64: -drive cache=writeback,file=/mnt/home/Rory/git/spacebar/server-master/sbtest.qcow2,id=drive1,if=none,index=1,werror=report: Could not open backing file: Could not open '/nix/store/prad4vz0ri7wkri1m8cw9pwwcmgbqkiw-nixos-disk-image/nixos.qcow2': No such file or directory
```

### Additional context

Reproducible across Nix, Lix, with nixos stable, unstable, master

Might be wrong issue type, i ahve no clue if this counts as a module or a package or whatever

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260225.ffae6ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260224-dev_6182a5e
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv32-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/Rory/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/Rory/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/Rory/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/Rory/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/rq5pyp0h8dlz7scy86mg2y87f9f4ixkg-lix-2.95.0-pre20260224-dev_6182a5e/share`
 - nixpkgs: `/nix/store/7dxj58m9gwgdg8c2br6sh2pjzjvznjgr-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495214
