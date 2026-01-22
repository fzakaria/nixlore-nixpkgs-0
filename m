From: "dodgerblue25" <dodgerblue25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.wallpaper-engine-plugin: crashes plasmashell
Date: Thu, 22 Jan 2026 03:48:53 +0000
Message-ID: <482533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482533
X-GitHub-Login: dodgerblue25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.11

### Describe the bug

When I opened the wallpaper settings and used it as the wallpaper module, `plasmashell` crashed immediately.

### Steps to reproduce

Open the wallpaper settings and use it as the wallpaper module. The package version is 0.5.4-unstable-2025-06-29.

### Expected behaviour

Desktop does not crash.

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I was using version 25.11 at the time, but I've switched to unstable version now.
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 26.05 (Yarara), 26.05pre930839.80e4adbcf899`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/nzgf73ja6sjiczl3mlm519habkrfbwng-nixos/nixos`

### Notify maintainers

@Sicheng-Pan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482533
