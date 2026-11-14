From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.copyous: crashes GNOME session
Date: Sat, 14 Nov 2026 22:15:57 +0000
Message-ID: <588377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588377
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

GNOME session crashes if Copyous is enabled
Log reads
```
Nov 14 19:45:09 opalvinyard .gnome-shell-wr[331473]: [Copyous] Using Gda 6.0 database
Nov 14 19:45:09 opalvinyard gnome-shell[331473]: JS ERROR: ImportError: Unable to load file async from: file:///home/anselmschueler/.local/share/copyous@boerdereinar.dev/highlight.min.js (Error opening file /home/anselmschueler/.local/share/copyous@boerdereinar.dev/highlight.min.js: No such file or directory)
```

### Steps to reproduce

Install Copyous

### Minimal reproducer

```nix

```

### Expected behaviour

not that

### Screenshots

_No response_

### Relevant log output

```console
Nov 14 19:45:09 opalvinyard .gnome-shell-wr[331473]: [Copyous] Using Gda 6.0 database
Nov 14 19:45:09 opalvinyard gnome-shell[331473]: JS ERROR: ImportError: Unable to load file async from: file:///home/anselmschueler/.local/share/copyous@boerdereinar.dev/highlight.min.js (Error opening file /home/anselmschueler/.local/share/copyous@boerdereinar.dev/highlight.min.js: No such file or directory)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/anselmschueler/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/anselmschueler/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/anselmschueler/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/anselmschueler/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/anselmschueler/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/w9cr5pxpnsil6zbyiknsnczg48af3gff-gnome-settings-daemon-51.0/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kwsb94d8w7xmkqziq86anppfx0xzqjwy-lix-2.95.4/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/yxkqzvl5bf7knrh55lbl5xjxksq6ydmp-source`



### Notify maintainers

@honnip 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588377
