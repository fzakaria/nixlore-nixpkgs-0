From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_latest: fails to start hyprland on laptop monitor
Date: Mon, 28 Jul 2025 17:37:22 +0000
Message-ID: <429142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429142
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hyprland starts on external monitor, but doesnt start on internal monitor

### Steps to reproduce

on latest nix flake update, rebuild to use Hyprland flake, and linuxPackages_latest on I think any laptop. laptop monitor fails to start GUI but does start on the HDMI monitor

### Expected behaviour

Hyprland(uwsm) starting on both monitors

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

nix-info will show wrong commit, as I have rolled back to previous unstable commit

### System metadata

fetching path input 'path:/nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11.20250725.7fd36ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/cdockter/.config/nix/nix.conf:/nix/store/6bbcsvb580zz9l82l6i2y1q8rhn3cncz-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/cdockter/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/cdockter/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/cdockter/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wj3i7v0q1nq602mnlfas38r13d5ss700-lix-2.94.0-pre-20250704_362bfd827f52/share`
 - nixpkgs: `/nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source`

### Notify maintainers

@thoughtpolice @TredwellGit @K900 @Ma27 @NeQuissimus @alyssais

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429142
