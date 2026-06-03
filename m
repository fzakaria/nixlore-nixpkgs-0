From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: papermc: update.py uses deprecated v2 API
Date: Wed, 03 Jun 2026 12:57:52 +0000
Message-ID: <527546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527546
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

the update.py script is using the v2 endpoint at https://api.papermc.io/v2/projects/paper which no longer updates.
The new v3 endpoint available at https://fill.papermc.io/v3/projects/paper has the latest versions under the new versioning system for minecraft.

### Steps to reproduce

use update.py

### Expected behaviour

the update.py script should pull in 26.1.1 and 26.1.2

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11pre1008282.331800de5053`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/6jw52bmf68qfpcyxhyh9gb1avir5x7s3-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p2hwi96xf5iwc719jspcn1c0dh3sn7rp-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`



### Notify maintainers

@aaronjanse @MayNiklas 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527546
