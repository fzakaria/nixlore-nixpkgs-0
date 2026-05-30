From: "BartlomiejLitwin" <BartlomiejLitwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plymouth: spinner theme not showing on boot
Date: Sat, 30 May 2026 18:48:37 +0000
Message-ID: <526076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526076
X-GitHub-Login: BartlomiejLitwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When plymouth enabled, ```spinner``` theme is not showing on boot. Instead it shows the ```text``` (the default one) theme.

Spinner theme appears only when I restart or shutdown my computer.

Issue occurs also when I change theme to something different.

In NixOS 25.11 issue did not occur.

### Steps to reproduce

1. Change ```nixpkgs.url``` to ```github:NixOS/nixpkgs/nixos-26.05``` in ```flake.nix```
2. Add ```boot.plymouth.enable = true;``` to ```configuration.nix```
3. Do ```nixos-rebuild switch``` and restart the system

### Expected behaviour

Any theme except ```text``` theme can appear on boot.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

[boot.log](https://github.com/user-attachments/files/28426506/boot.log)

[cmdline.txt](https://github.com/user-attachments/files/28426529/cmdline.txt)

[flake.nix.txt](https://github.com/user-attachments/files/28426648/flake.nix.txt)

[configuration.nix.txt](https://github.com/user-attachments/files/28426650/configuration.nix.txt)

[plymouth-debug.log](https://github.com/user-attachments/files/28426497/plymouth-debug.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-xanmod1, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526076
