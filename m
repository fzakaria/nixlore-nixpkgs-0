From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: silently fails to `--upgrade` on systems without channels
Date: Wed, 08 Apr 2026 22:57:39 +0000
Message-ID: <508102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508102
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

At least with `nix.channel.enable = false`, `nixos-rebuild` doesn't emit any warnings when using `--upgrade`.

### Steps to reproduce

On a flake based system, disable channels and try to use `nixos-rebuild --upgrade build`.
It does not emit any warnings.

### Expected behaviour

A warning should be printed when there are no channels to update.

### Additional context

I found out about this when a friend did exactly this and thought it worked to upgrade their system.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/seraph/.config/nix/nix.conf:/home/seraph/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/seraph/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/seraph/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/seraph/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mh58z81w3jic0pla0j4yh5sq7ydc2kvy-lix-2.94.0/share`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`


### Notify maintainers

@thiagokokada 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508102
