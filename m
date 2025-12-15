From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alsa-scarlett-gui: Firmware directory /usr/lib/firmware/scarlett2 does not exist
Date: Mon, 15 Dec 2025 13:33:23 +0000
Message-ID: <471026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471026
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When starting alsa-scarlett-gui, an error message "Firmware directory /usr/lib/firmware/scarlett2 does not exist" appears in the logs

### Steps to reproduce

1. Start `alsa-scarlett-gui`


### Expected behaviour

It starts without errors

### Screenshots

_No response_

### Relevant log output

```console
❯ alsa-scarlett-gui 

(.alsa-scarlett-gui-wrapped:1458450): Gtk-WARNING **: 14:29:46.417: Unknown key gtk-modules in /home/turion/.config/gtk-4.0/settings.ini
Firmware directory /usr/lib/firmware/scarlett2 does not exist
Level Meter control not found
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:802: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:834: FINISHME: support more multi-planar formats with DRM modifiers
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.05 (Warbler), 25.05.20251120.c58bc7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/turion/.config/nix/nix.conf:/nix/store/vq4rhcvzirkrdqpjbvza22ifnp6q444w-plasma-workspace-6.3.6/etc/xdg/nix/nix.conf:/nix/store/m6k74jfgvy3k8w4z8qdhpxw003534245-kglobalacceld-6.3.6/etc/xdg/nix/nix.conf:/nix/store/c88yrfvfd7a4z9irkch1c2y0smc65pr3-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/turion/.config/kdedefaults/nix/nix.conf:/nix/store/vq4rhcvzirkrdqpjbvza22ifnp6q444w-plasma-workspace-6.3.6/etc/xdg/nix/nix.conf:/nix/store/m6k74jfgvy3k8w4z8qdhpxw003534245-kglobalacceld-6.3.6/etc/xdg/nix/nix.conf:/nix/store/c88yrfvfd7a4z9irkch1c2y0smc65pr3-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/turion/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/turion/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/turion/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/turion/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg6pv5f01vj5w6k7scy2zfvnkcgbifcw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/hr5pl7m833kkr0zv98iydy7mxyl10qld-source`


### Notify maintainers

@mdorman 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471026
