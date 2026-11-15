From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/budgie: displays overlap by default
Date: Sun, 15 Nov 2026 20:09:24 +0000
Message-ID: <588724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588724
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I tested the budgie desktop and it looks like a horrible broken mess.

### Steps to reproduce

The wiki says this, but it is outdated:
```
services.xserver.enable = true;
services.xserver.desktopManager.budgie.enable = true;
services.xserver.displayManager.lightdm.enable = true;

# Optional: 
services.displayManager.defaultSession = "budgie-desktop";
```
use with 3 displays

### Expected behaviour

working desktop

i would expect there to be a mirror screen setting, but not this broken mess

### Screenshots

https://github.com/user-attachments/assets/974fd076-2feb-40bc-a66f-12b4c6f2ac4e

You have to increase the size of the display settings to even see that all screens overlap, which explains why the 3 screens look broken.

https://github.com/user-attachments/assets/6166806c-c86a-415e-93a5-bac3740586f9

### Relevant log output
```console

```
### Additional context

I think no user should be exposed to this horrible experience, so with this first impression alone, i think the desktop should get removed from user facing UI like the installer.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.05 (Yarara), 26.05.14234.f1e5c356f35d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/mxf1h9nsb4p0cxfq0jyfhnnpigh5wgcs-nixos-26.05/nixos`

### Notify maintainers

@bobby285271 @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588724
