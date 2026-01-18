From: "Lgmrszd" <Lgmrszd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp: missing some icons when using with kde plasma
Date: Sun, 18 Jan 2026 20:48:46 +0000
Message-ID: <481425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481425
X-GitHub-Login: Lgmrszd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Some of the icons in Gimp are missing, notably the Text Tool pop-up menu icons with text effects

### Steps to reproduce

- Launch Gimp and create new image
- Use Text Tool to spawn text tool menu

### Expected behaviour

All icons are present

### Screenshots

https://github.com/user-attachments/assets/5e854c06-ebdc-4c62-b361-9caddaff7a38

### Relevant log output
```console

```
### Additional context

I am running gimp on kde plasma with wayland session, if this is relevant, also I haven't tested if icons are present in GNOME or other environments.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4-zen1, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260115-dev_62519f8
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lgm/.config/nix/nix.conf:/home/lgm/.config/kdedefaults/nix/nix.conf:/nix/store/3i57n717jwfkc8i76gslcrf4p6v37nig-plasma-workspace-6.5.4/etc/xdg/nix/nix.conf:/nix/store/iby6ksji0brmicfnl0ghmwz657q0dpp1-kglobalacceld-6.5.4/etc/xdg/nix/nix.conf:/nix/store/kv89n0hfwra3zggbsqn4yyp3vyvhqsq0-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/lgm/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lgm/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lgm/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lgm/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/93bq362fj46r5pb7f88zym1jpcx0g9s0-lix-2.95.0-pre20260115-dev_62519f8/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nixPath`

### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481425
