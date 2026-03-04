From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ath9k-htc-blobless-firmware-unstable
Date: Wed, 04 Mar 2026 15:43:07 +0000
Message-ID: <496595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496595
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix-build -A ath9k-htc-blobless-firmware-unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321278891

### Relevant log output

```console
Too long to paste here, log is at:

https://hydra.nixos.org/build/321278891
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05pre955442.dd9b079222d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/guyc/.config/nix/nix.conf:/nix/store/jk9vwfnmmmwh1xgaj34qpif57nch5vys-kglobalacceld-6.6.1/etc/xdg/nix/nix.conf:/home/guyc/.config/kdedefaults/nix/nix.conf:/nix/store/gyb93vs949yrv1732rpfhlrfkdjzs5yc-plasma-workspace-6.6.1/etc/xdg/nix/nix.conf:/nix/store/3zzz5ifxxk9pb9wgw8gf8d2ampkh19cb-baloo-6.23.0/etc/xdg/nix/nix.conf:/home/guyc/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/guyc/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/guyc/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/guyc/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496595
