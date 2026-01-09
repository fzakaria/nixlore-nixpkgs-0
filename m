From: "shirok1" <shirok1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fex: build failure
Date: Fri, 09 Jan 2026 06:28:34 +0000
Message-ID: <478310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478310
X-GitHub-Login: shirok1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```
The following tests FAILED:
        1622 - jit_1/Test_64Bit_Primary/Primary_63_2.asm (Failed)
        1623 - jit_500/Test_64Bit_Primary/Primary_63_2.asm (Failed)
        1624 - jit_500_m/Test_64Bit_Primary/Primary_63_2.asm (Failed)
        2795 - jit_1/Test_64Bit_Secondary/07_XX_04.asm (Failed)
        2796 - jit_500/Test_64Bit_Secondary/07_XX_04.asm (Failed)
        2797 - jit_500_m/Test_64Bit_Secondary/07_XX_04.asm (Failed)
        6395 - jit_1/Test_32Bit_Secondary/07_XX_04.asm (Failed)
        6396 - jit_500/Test_32Bit_Secondary/07_XX_04.asm (Failed)
        6397 - jit_500_m/Test_32Bit_Secondary/07_XX_04.asm (Failed)
```

### Steps to reproduce

it can be reproduced in hydra
https://hydra.nixos.org/build/318496552

### Expected behaviour

build success

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05.20260107.5912c17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-linux
Additional system types: x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/shiroki/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/shiroki/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/shiroki/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/shiroki/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/g56167gprs84z3hj6plixq33s3k6zik4-lix-2.93.3/share`
 - nixpkgs: `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478310
