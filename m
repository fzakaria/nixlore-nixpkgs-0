From: "Librist-org" <Librist-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amule and clementine: Missing program icons
Date: Sat, 16 Aug 2025 08:09:03 +0000
Message-ID: <434169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434169
X-GitHub-Login: Librist-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

NixOS 25.05 | GNOME 48 | Wayland

~~Three~~ Two programs (installed via nixpkgs) are missing an icon:
- aMule: no icon in the menu and in the dock when the application is launched
- ~~ProtonVPN: icon present in the menu but absent from the dock~~
- Clementine: icon present in the menu but absent from the dock

See screenshot.

### Steps to reproduce

_in configuration.nix:_
```
environment.systemPackages = with pkgs; [
  amule
  protonvpn-gui
  clementine
];
```
Just launch the programs.

### Expected behaviour

The program icon appears in the Applications menu, and in the dock when the program is open.

### Screenshots

https://github.com/user-attachments/assets/5dc8b9e3-0ad0-400a-8fdf-5ec19704ace0

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.808338.ad7196ae55c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/xvhjfsk5qny202r5kk6w3c3wihrs1qlj-nixos-25.05/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434169
