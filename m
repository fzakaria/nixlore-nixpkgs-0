From: "riking" <riking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: miraclecast: bad interpreter python3
Date: Thu, 16 Apr 2026 00:32:52 +0000
Message-ID: <510449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510449
X-GitHub-Login: riking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```
$ gstplayer
bash: /nix/store/343yck8ziqn5zr4c2a9xfdpv9vaqwy8b-miraclecast-1.0-unstable-2024-07-13/bin/gstplayer: /usr/bin/python3: bad interpreter: No such file or directory
```

### Steps to reproduce

`nix-shell -p miraclecast --run gstplayer`

### Expected behaviour

NixOS packages never install binaries with incorrect interpreters

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 26.05 (Yarara), 26.05pre956934.cf59864ef8aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kane/.config/nix/nix.conf:/nix/store/7wds7al47kz1h2pd2rh4asnw13v06g11-plasma-workspace-6.6.1/etc/xdg/nix/nix.conf:/nix/store/jk9vwfnmmmwh1xgaj34qpif57nch5vys-kglobalacceld-6.6.1/etc/xdg/nix/nix.conf:/nix/store/3zzz5ifxxk9pb9wgw8gf8d2ampkh19cb-baloo-6.23.0/etc/xdg/nix/nix.conf:/home/kane/.config/kdedefaults/nix/nix.conf:/home/kane/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kane/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kane/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kane/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/i2k3k2y8k45xzcigv3dyhbdgzwf4l0br-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/510449
