From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS:_`scudo`_malloc_provider_causes_=E2=80=9Cmemory_exhausted?= =?utf-8?q?=E2=80=9D_in_`dd`_and_`cat_-v`?=
Date: Sat, 08 Nov 2025 22:22:48 +0000
Message-ID: <459884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459884
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The `scudo` malloc provider causes `cat -v` and `dd` to fail with incorrect “memory exhausted” errors.

### Steps to reproduce

1. Select the `scudo` malloc provider in `/etc/nixos/configuration.nix`.
2. Run `cat -v` or `dd`.

### Expected behaviour

Works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Switching to `grapheneos-hardened` makes the problem go away.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version:
   ```
   nix-env (Lix, like Nix) 2.93.3
   System type: x86_64-linux
   Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
   Features: gc, signed-caches
   System configuration file: /etc/nix/nix.conf
   User configuration files: /home/demi/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/demi/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/demi/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/demi/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/demi/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
   Store directory: /nix/store
   State directory: /nix/var/nix
   Data directory: /nix/store/jsm35mkk7kp6yd268rfwhp4f1bs0h397-lix-2.93.3/share
   ```
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`



### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/459884
