From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin-desktop: video no longer plays
Date: Mon, 11 May 2026 16:50:02 +0000
Message-ID: <519073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519073
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I experience the same issue as reported here: https://github.com/jellyfin/jellyfin-desktop/issues/303
I suspect one of jellyfin-desktop's dependencies (mpv?) had a breaking change which caused this as the application itself hasn't changed in a while.

Note that, as discussed in the issue linked above, the Jellfyin devs have archived the Qt application that's currently packaged (v2.0.0), and are working on a replacement (v3).
So maybe the best move here is yanking the package before 26.05 is stable, instead of fixing this specific issue. Up to you of course, I'm creating this issue to be sure you know about the situation.

ATM I'm just using an older nixpkgs for jellyfin-desktop as a workaround.

### Steps to reproduce

Try to play a video.

### Expected behaviour

It plays.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260503.0fc700b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/me/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/me/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/me/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/me/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/35kpjdgnfzazxq14rcq5f5lzrzlqlpal-lix-2.95.1/share`
 - nixpkgs: `/nix/store/crdl4g58d2blw3m2wlmb5dy765aibvcv-source`

### Notify maintainers

@jojosch @kranzes @paumr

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
GitHub: https://github.com/NixOS/nixpkgs/issues/519073
