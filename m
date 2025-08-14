From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tiled: r-ryantm merge caused package downgrade, 1.11.90 is actually older than 1.11.2
Date: Thu, 14 Aug 2025 02:28:39 +0000
Message-ID: <433541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433541
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/commit/c7320fe37790168250d413bddfd0ad6b16b22719

See https://github.com/NixOS/nixpkgs/pull/403048

Please refer to https://github.com/mapeditor/tiled/tags and the release order. This is a package downgrade.

### Steps to reproduce

https://github.com/NixOS/nixpkgs/commit/c7320fe37790168250d413bddfd0ad6b16b22719

Please refer to https://github.com/mapeditor/tiled/tags and the release order. This is a package downgrade.

### Expected behaviour

It should still be at 1.11.2, since it is the newest release. 1.11.90 was a pre-release build

### Screenshots

https://github.com/user-attachments/assets/5aa0d2b3-46a4-4808-b35f-0bdce0f2cf4a

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
at 19:26:15 ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3-pre20250722-7ac20fc
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kat/.config/nix/nix.conf:/nix/store/cy6z5l8azd1rqd1rayf0qljrriw1zbyx-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kat/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/kat/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kat/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kat/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/virrif0xz8ky0namyg2cmpw71yniyjy6-lix-2.93.3-pre20250722-7ac20fc/share`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

@dywedir @ryan4yin

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433541
