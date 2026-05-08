From: "evlli" <evlli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: firmware updater can not update steam controller (2026)
Date: Fri, 08 May 2026 18:33:23 +0000
Message-ID: <518150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518150
X-GitHub-Login: evlli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

part way trough the setup of the controller an empty dialog stops all progress.
no lines in the steam log about any of this.

### Steps to reproduce

* Open Steam
* Plug in controller
* Press `next` on the controller onboarding screen.
* *witness the empty dialog box*

### Expected behaviour

the initial setup process continues by doing firmware updates

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

issue has been filed with steam support too and I'll keep both tickets in sync best I can

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.82, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/evlli/.config/nix/nix.conf:/nix/store/ma4gchq646mkkyh38a63kwfssgwhq7z6-plasma-workspace-6.5.6/etc/xdg/nix/nix.conf:/nix/store/6clc7pl6b3l4d5smwx4bkwnp59s9zx05-kglobalacceld-6.5.6/etc/xdg/nix/nix.conf:/nix/store/1aqmfdh493dgvsy9h37kph1giir8vmq8-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/evlli/.config/kdedefaults/nix/nix.conf:/nix/store/ma4gchq646mkkyh38a63kwfssgwhq7z6-plasma-workspace-6.5.6/etc/xdg/nix/nix.conf:/nix/store/6clc7pl6b3l4d5smwx4bkwnp59s9zx05-kglobalacceld-6.5.6/etc/xdg/nix/nix.conf:/nix/store/1aqmfdh493dgvsy9h37kph1giir8vmq8-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/evlli/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/evlli/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/evlli/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/evlli/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gdxrycycvhnhgg13rqmhmcfv16bbl7s0-lix-2.93.3/share`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

### Notify maintainers

@jagajaga @Atemu @K900 @mkg20001

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518150
