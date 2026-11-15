From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xfce: panels are displays on 3rd screen (that is off)
Date: Sun, 15 Nov 2026 21:15:23 +0000
Message-ID: <588752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588752
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The first impression of starting Xfce on NixOS is that the panels are displays on 3rd screen (that is off). So on my main screen i see only the wallpaper and can't do anything.

### Steps to reproduce

Setup Xfce according to Wiki:
```
  services.xserver.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.displayManager.defaultSession = "xfce";
```
### Expected behaviour

Panels on my main screen. It is screen 1 in the display settings, but not guaranteed.

### Screenshots

I disconnected the 3rd screen, so it is now on the second.

https://github.com/user-attachments/assets/a4c99088-6e48-4e19-af02-d690e2708da7

### Relevant log output
```console

```
### Additional context

This first impression is so horrible that i think we shouldn't recommend this desktop to users, e.g. in the installer.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.05 (Yarara), 26.05.14234.f1e5c356f35d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/mxf1h9nsb4p0cxfq0jyfhnnpigh5wgcs-nixos-26.05/nixos`

### Notify maintainers

@NixOS/xfce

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588752
