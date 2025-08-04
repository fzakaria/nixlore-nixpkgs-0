From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xidlehook: Unmaintained upstream
Date: Mon, 04 Aug 2025 13:47:42 +0000
Message-ID: <430931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430931
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Looks like upstream maintainer is [not with us](https://github.com/jD91mZM2/xidlehook/issues/72) anymore. As a result, bugs are creeping in.

There are forks both on GitHub _and_ Gitlab, but each seems to solve their own set of problems, as expected.

I am opening this ticket for awareness, since the package has [no maintainer set](https://github.com/NixOS/nixpkgs/blob/48261f9391b9f61dca9c257e58dcac7cd9287131/pkgs/by-name/xi/xidlehook/package.nix#L52) in Nixpkgs.

Maybe time to remove it, or change the source to the most maintained fork?



### Steps to reproduce

You can check the [upstream issue tracker](https://github.com/jD91mZM2/xidlehook/issues) and its pull requests, I was overriding source with a fork for the [fullscreen detection issue](https://github.com/jD91mZM2/xidlehook/pull/71), but after 25.05 it also started to fail with rust compilation errors. Not putting here since it's not relevant with the source defined in Nixpkgs package, it has enough bugs reported.

### Expected behaviour

A maintained package

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.05 (Warbler), 25.05.20250801.59e6964`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gurkan/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gurkan/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gurkan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gurkan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xm1wr0cf6kpcdfwpi0arknlr5iljy751-lix-2.91.3/share`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/etc/nix/path/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430931
