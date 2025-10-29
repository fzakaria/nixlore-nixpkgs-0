From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autokey: autokey-gtk does not start
Date: Wed, 29 Oct 2025 19:19:05 +0000
Message-ID: <456801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456801
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`ModuleNotFoundError: No module named 'imghdr'`

### Steps to reproduce
```bash
> nix shell nixpkgs#autokey
> autokey-gtk
```
### Expected behaviour

it should workie

### Screenshots

_No response_

### Relevant log output
```console
❯ nix shell nixpkgs#autokey
▔▔▔▔▔  fish 4.1.2 on  NixOS 25.11
❯ autokey-gtk 
Traceback (most recent call last):
  File "/nix/store/bsi82d1azlsb04h8plfkf5jzfyhqyjb6-autokey-0.96.0/bin/.autokey-gtk-wrapped", line 6, in <module>
    from autokey.gtkui.__main__ import main
  File "/nix/store/bsi82d1azlsb04h8plfkf5jzfyhqyjb6-autokey-0.96.0/lib/python3.13/site-packages/autokey/gtkui/__main__.py", line 4, in <module>
    from autokey.gtkapp import Application
  File "/nix/store/bsi82d1azlsb04h8plfkf5jzfyhqyjb6-autokey-0.96.0/lib/python3.13/site-packages/autokey/gtkapp.py", line 39, in <module>
    from autokey import service, monitor
  File "/nix/store/bsi82d1azlsb04h8plfkf5jzfyhqyjb6-autokey-0.96.0/lib/python3.13/site-packages/autokey/service.py", line 37, in <module>
    import autokey.scripting
  File "/nix/store/bsi82d1azlsb04h8plfkf5jzfyhqyjb6-autokey-0.96.0/lib/python3.13/site-packages/autokey/scripting/__init__.py", line 24, in <module>
    from . import highlevel
  File "/nix/store/bsi82d1azlsb04h8plfkf5jzfyhqyjb6-autokey-0.96.0/lib/python3.13/site-packages/autokey/scripting/highlevel.py", line 9, in <module>
    import imghdr
ModuleNotFoundError: No module named 'imghdr'
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspace-6.5.0/etc/xdg/nix/nix.conf:/nix/store/w7ijd1nbilqf7818rwkdq4y2gdyx17ri-kglobalacceld-6.5.0/etc/xdg/nix/nix.conf:/nix/store/kkspq3hkpk1pma05268yxz5cpd00fvpr-baloo-6.19.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspace-6.5.0/etc/xdg/nix/nix.conf:/nix/store/w7ijd1nbilqf7818rwkdq4y2gdyx17ri-kglobalacceld-6.5.0/etc/xdg/nix/nix.conf:/nix/store/kkspq3hkpk1pma05268yxz5cpd00fvpr-baloo-6.19.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/sja6jggc51h6cgq6iqffrjykh2lx6hw1-lix-2.93.3/share`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@kliu128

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456801
