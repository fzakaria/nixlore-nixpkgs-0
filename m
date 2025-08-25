From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xkeyboard-config: option `fkeys:basic_13-24` does not work
Date: Mon, 25 Aug 2025 09:40:35 +0000
Message-ID: <436730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436730
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If you try to press F13-F24, `xev`/`wev` don't print anything. After some googling, I found [this](https://wiki.hypr.land/Configuring/Uncommon-tips--tricks/#set-f13-f24-as-usual-function-keys), and after setting this option, F13-F24 keys still don't work.

### Steps to reproduce

Remap some key to F13, open `xev`/`wev` and try to press it, observe that nothing happens

### Expected behaviour

`xev`/`wev` would see the key

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have some free keys on my mouse, so I remapped those to F13-F24.

I use Hyprland (Wayland) and cannot try on X11 because I do not have an appropriate compositor. Also, found this workaround, but it doesn't work as well

```
# ~/.Xmodmap
keycode 191 = F13 F13 F13 F13 F13 F13
keycode 192 = F14 F14 F14 F14 F14 F14
keycode 193 = F15 F15 F15 F15 F15 F15
keycode 194 = F16 F16 F16 F16 F16 F16
keycode 195 = F17 F17 F17 F17 F17 F17
keycode 196 = F18 F18 F18 F18 F18 F18
keycode 197 = F19 F19 F19 F19 F19 F19
keycode 198 = F20 F20 F20 F20 F20 F20
keycode 199 = F21 F21 F21 F21 F21 F21
keycode 200 = F22 F22 F22 F22 F22 F22
keycode 201 = F23 F23 F23 F23 F23 F23
keycode 202 = F24 F24 F24 F24 F24 F24
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1-zen1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250819-001c70d
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/perchun/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/perchun/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/perchun/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/perchun/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/b1w9ng87ssffnmd5rhfknm30s36bilkk-lix-2.94.0-dev-pre20250819-001c70d/share`
 - nixpkgs: `/etc/nix/path/nixpkgs`

### Notify maintainers

@quantenzitrone, it seems like you recently did a cleanup on X11 infrastructure. I cannot find any maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436730
