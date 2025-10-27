From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nanovna-saver: doesn't install .desktop file
Date: Mon, 27 Oct 2025 16:47:31 +0000
Message-ID: <456245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456245
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The latest release has a .desktop file [in the repo](https://github.com/NanoVNA-Saver/nanovna-saver/blob/v0.7.3/NanoVNASaver.desktop) for `NanoVNASaver-gui`, but it is not in the final package.
It can still be launched from the command line but not launchers.

### Steps to reproduce

Install
See no `.desktop` file is present
Confirm it otherwise works by running it from the command line

### Expected behaviour

`NanoVNASaver.desktop` placed in `$out/share/applications/`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Thanks for the package! Not sure how to fix this bug myself.

### System metadata

fetching path input 'path:/nix/store/9vlgmff04ygym3d24mci9ws579xibax1-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.05 (Warbler), 25.05.20251022.c8aa8cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/merikei/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/merikei/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/merikei/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/merikei/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/merikei/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/i97zw5x4h9jd0q8896gp6wmx05la08cj-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i45igvfrlqp9ahwzz40fsivfjmwcrnxn-lix-2.91.3/share`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/9vlgmff04ygym3d24mci9ws579xibax1-source`

### Notify maintainers

@zaninime @hesiod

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456245
