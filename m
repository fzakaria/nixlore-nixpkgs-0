From: "Joibel" <Joibel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.forge: incompatible with gnome 49 in 25.11
Date: Mon, 01 Dec 2025 09:58:28 +0000
Message-ID: <466772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466772
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The package gnomeExtensions.forge doesn't work with gnome 49 as packaged in 25.11.

Forge is pretty unmaintained https://github.com/forge-ext/forge has two issues at the top of the readme to attempt to get it maintained).

I'm led to believe that it does actually work https://github.com/forge-ext/forge/issues/491 but there isn't a release with support in it (yet)

### Steps to reproduce

Install gnomeExtensions.forge on 25.11 without forcing anything and it won't be an enableable extension.

### Expected behaviour

I would expect to be able to use the forge extension

### Screenshots

https://github.com/user-attachments/assets/0eb4c4ac-646f-4e76-8d28-050d2ba2d179

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11.650.8bb5646e0bed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-oldversion-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/z1dcmczhn4abgvm94nqmdm1lc4i2df4f-nixos-25.11/nixos`

### Notify maintainers

@honnip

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466772
