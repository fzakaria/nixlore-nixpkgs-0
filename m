From: "MayNoii" <MayNoii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: `interface` options out of date with upstream
Date: Sat, 02 May 2026 19:34:41 +0000
Message-ID: <515946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515946
X-GitHub-Login: MayNoii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

As of [release 12.0.0](https://github.com/Limine-Bootloader/Limine/blob/v12.0.0/ChangeLog), the options `interface_branding_colour`, `interface_help_colour` and `interface_help_colour_bright` take an `RRGGBB` hexadecimal value instead of 0-7 color index. However, the limine module's option `interface.brandingColor` still only accepts null or an integer, while there are no module options corresponding to the `interface_help_colour` and `interface_help_colour_bright` values.

### Steps to reproduce

N/A

### Expected behaviour

The limine module should have `interface.helpColor` and `interface.helpColorBright` options, corresponding to upstream settings, and they, as well as `interface.brandingColor`, should accept `RRGGBB` strings instead of integers.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/moon/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/moon/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/moon/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/moon/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/moon/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2sh4cpgxyrvxn7w9snqznhla0xmwsr7g-lix-2.95.1/share`
 - nixpkgs: `/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source`

### Notify maintainers

@JohnRTitor @lzcunt @Prince213 @programmerlexi @ryand56 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515946
