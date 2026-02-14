From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vvvvvv: music does not work
Date: Sat, 14 Feb 2026 21:53:12 +0000
Message-ID: <490516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490516
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Music does not play anywhere in the game. This only happens with builds of the game from recent nixpkgs versions.

### Steps to reproduce

The music is broken when running the game like this:
```
NIXPKGS_ALLOW_UNFREE=1 nix run github:nixos/nixpkgs/nixos-25.11#vvvvvv --impure
```

The issue also occurs when using `nixos-unstable`. The issue does not occur with `nixos-24.11` (the game doesn't launch at all with `nixos-25.05`)

### Expected behaviour

The music should play

### Screenshots

_No response_

### Relevant log output

```console
INFO: SDL_INIT_AUDIO failed: 
[INFO] Loading music from PPPPPP blob...
[ERROR] Unable to queue sound buffer
```

### Additional context

Two other people have reproduced this bug, so I doubt it's anything to do with any particular NixOS setup.

P.S. Could this have to do with the switch to the `sdl3` based `sdl2` compat layer?

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251202.1aab892`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/moon/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/moon/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/moon/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/moon/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg6pv5f01vj5w6k7scy2zfvnkcgbifcw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/nkr0b18rq2fm67mxv5w26sf03p2bbxqb-source`
```

### Notify maintainers

There doesn't seem to be any.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490516
