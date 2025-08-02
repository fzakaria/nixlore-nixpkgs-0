From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fishPlugins.forgit: awk not found
Date: Sat, 02 Aug 2025 18:56:40 +0000
Message-ID: <430441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430441
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

awk not found with fish forgit plugin even when added gawk as installed package system wide


### Steps to reproduce

1. add forgit plugin
2. use fish and forgit with homemanager
3. rebuild the system and look into homemanager service lik "journalctl -eu home-manager-xyz00777.service"

### Expected behaviour

that it does not say that awk is missing

### Screenshots

_No response_

### Relevant log output

```console
Aug 02 20:43:23 NCC-1031 hm-activate-xyz00777[2352]: fish: Unknown command: awk
Aug 02 20:43:23 NCC-1031 hm-activate-xyz00777[2352]: /run/current-system/sw/share/fish/vendor_conf.d/forgit.plugin.fish (line 18):
Aug 02 20:43:23 NCC-1031 hm-activate-xyz00777[2352]: set | awk -F ' ' '{ print $1 }' | grep FORGIT_ | while read var
Aug 02 20:43:23 NCC-1031 hm-activate-xyz00777[2352]:       ^~^
Aug 02 20:43:23 NCC-1031 hm-activate-xyz00777[2352]: from sourcing file /run/current-system/sw/share/fish/vendor_conf.d/forgit.plugin.fish
Aug 02 20:43:23 NCC-1031 hm-activate-xyz00777[2352]:         called on line 254 of file /nix/store/72wavnz6zncpbg6alfb8vkay7cz766bd-fish-4.0.2/share/fish/config.fish
Aug 02 20:43:23 NCC-1031 hm-activate-xyz00777[2352]: from sourcing file /nix/store/72wavnz6zncpbg6alfb8vkay7cz766bd-fish-4.0.2/share/fish/config.fish
Aug 02 20:43:23 NCC-1031 hm-activate-xyz00777[2352]:         called during startup
```

### Additional context

not directly correct but maybe its relevant(?)
https://gitlab.gnome.org/GNOME/gnome-build-meta/-/issues/1103


### System metadata

fetching path input 'path:/nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250731.94def63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/xyz00777/.config/nix/nix.conf:/nix/store/dvi1qvvgi1dl19zqazrj9kz385s48rk5-plasma-workspace-6.4.3/etc/xdg/nix/nix.conf:/nix/store/5fibzp71i3k35jjsrfpnajnrcyf7yl6s-kglobalacceld-6.4.3/etc/xdg/nix/nix.conf:/nix/store/bzb99vsk65vdnahdbbljari9clqn461z-baloo-6.16.0/etc/xdg/nix/nix.conf:/home/xyz00777/.config/kdedefaults/nix/nix.conf:/nix/store/dvi1qvvgi1dl19zqazrj9kz385s48rk5-plasma-workspace-6.4.3/etc/xdg/nix/nix.conf:/nix/store/5fibzp71i3k35jjsrfpnajnrcyf7yl6s-kglobalacceld-6.4.3/etc/xdg/nix/nix.conf:/nix/store/bzb99vsk65vdnahdbbljari9clqn461z-baloo-6.16.0/etc/xdg/nix/nix.conf:/home/xyz00777/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/xyz00777/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/xyz00777/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/xyz00777/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/xyz00777/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/77m0y0vy6hmvp7vndljl9005ynxhkvf9-lix-2.91.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source`

### Notify maintainers

@happysalada 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430441
