From: "Kisel13" <Kisel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/installation-media: cannot boot in UEFI mode
Date: Mon, 21 Jul 2025 20:09:11 +0000
Message-ID: <427235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427235
X-GitHub-Login: Kisel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I have a no-name Chinese X79 motherboard (Atermiter "X79G") with an American Megatrends BIOS. Secure Boot is not supported, which is fine.

However, when I try to boot the official NixOS 25.05 installation media in UEFI mode (both graphical and minimal ISOs), the system hangs on the bootloader menu. As soon as I press any key, the system immediately exits the menu and boots into my existing Arch Linux installation from the internal SSD.

I confirmed that the USB stick is correctly written in UEFI mode using dd, exactly as described in the official NixOS documentation. The UEFI boot entry appears correctly in the boot device menu as UEFI: <USB name>, and I select it explicitly.

My Arch Linux system is installed in UEFI mode and runs without issues, so UEFI support on this motherboard does work in general.

Interestingly, if I select the same USB stick in legacy mode, the NixOS installer boots successfully — but it installs the system in legacy (BIOS) mode, which I don't want.

This issue seems specific to the NixOS installer in UEFI mode on this hardware. Other UEFI-enabled systems like my Arch setup work fine.

### Steps to reproduce

Boot from USB drive, select any option, press any key

### Expected behaviour

Normal boot

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

My current OS is the Arch Linux, I cannot install NixOS

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427235
