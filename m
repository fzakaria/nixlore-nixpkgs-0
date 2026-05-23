From: "joendter" <joendter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: entangle: doesn't recognise ipevo camera
Date: Sat, 23 May 2026 08:56:47 +0000
Message-ID: <523284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523284
X-GitHub-Login: joendter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

While having my ipevo 4k camera (model number [CDVU-08IP](CDVU-08IP)) attached and entagle open, entangle still reports "no camera connected".
The camera works, as `kdePackages.kamoso` was able to use it just fine.

### Steps to reproduce

open nix-shell with entangle `nix-shell -p entangle`
plug in ipevo 4k camera
open entangle using `entangle`
-> entangle doesn't show any camera connected (doing connect... refresh doesn't do anything either)

### Expected behaviour

Camera successfully detected and able to take pictures

### Screenshots

https://github.com/user-attachments/assets/955477f0-5299-42ef-a927-fdb9c4121c42

### Relevant log output
```console

```
### Additional context

log provided for `entangle -dg`
[entangle.log](https://github.com/user-attachments/files/28173375/entangle.log)
lsusb lists camera:
```
lsusb
Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 001 Device 002: ID 05e3:0608 Genesys Logic, Inc. Hub
Bus 001 Device 003: ID 046d:0acb Logitech, Inc. G435 Wireless Gaming Headset
Bus 001 Device 004: ID 1532:0098 Razer USA, Ltd Razer DeathAdder Essential
Bus 001 Device 005: ID 046d:c326 Logitech, Inc. Washable Keyboard K310
Bus 001 Device 006: ID 1462:7c56 Micro Star International MYSTIC LIGHT 
Bus 001 Device 009: ID 1778:0227 IPEVO Corp. IPEVO V4K
Bus 002 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
Bus 003 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 004 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05pre980183.4bd9165a9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ianzvm1dlg3vaj64m39j9r1ha89ksdqy-nixos/nixos`

### Notify maintainers

@ShamrockLee
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523284
