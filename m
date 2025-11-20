From: "xerz-one" <xerz-one@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm: version 49.1 unable to start
Date: Thu, 20 Nov 2025 21:31:08 +0000
Message-ID: <463561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463561
X-GitHub-Login: xerz-one
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to start up my NixOS configuration, GDM fails and instead a virtual TTY is displayed in its place.

### Steps to reproduce

As far as I can tell, enabling GDM should suffice. I might, however, have configuration-specific issues that might be triggering this issue. Further testing might be required.

### Expected behaviour

GDM works.

### Screenshots

_No response_

### Relevant log output

```console
Nov 20 21:32:39 adachi systemd[1]: Starting Display Manager...
Nov 20 21:32:39 adachi systemd[1]: Started Display Manager.
Nov 20 21:32:39 adachi gdm[2009]: Gdm: GdmLaunchEnvironment: Failed to set owner of /var/empty: Operation not permitted
Nov 20 21:32:39 adachi gdm[2009]: GLib-GObject: g_object_set: assertion 'G_IS_OBJECT (object)' failed
Nov 20 21:36:58 adachi systemd[1]: Stopping Display Manager...
Nov 20 21:36:58 adachi systemd[1]: display-manager.service: Deactivated successfully.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0-rc3, NixOS, 25.11 (Xantusia), 25.11.20251120.a8d610a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/xerz/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/xerz/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/xerz/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/xerz/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/xerz/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w2ndikciwh9hzfk8g3j5lg6yxiqx4kwf-lix-2.94.0/share`
 - nixpkgs: `/nix/store/hhyjq4dr4w4dwssm8vzq4cfjzxixhanp-source`
```

### Notify maintainers



---

@bobby285271 @dasj19 @hedning @jtojnar

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463561
