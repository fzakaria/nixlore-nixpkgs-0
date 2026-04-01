From: "Hnaguski" <Hnaguski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wlr: missing option to specify package for xdg-desktop-portal-wlr
Date: Wed, 01 Apr 2026 05:14:17 +0000
Message-ID: <505553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505553
X-GitHub-Login: Hnaguski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The `wlr.nix` module does not have a `package` option, which makes it difficult to use an alternative package providing xdg-desktop-portal-wlr

### Steps to reproduce

`xdg.portal.wlr.package` option doesn't exist 

### Expected behaviour

`xdg.portal.wlr.package` allows a user to set a package to provide xdg-desktop-portal-wlr

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

It might also be nice to add this option to the other xdg.portal modules

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.8352.107cba9eb4a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/5zjwlkmj91jrdlj6xlx75xgndljdzwca-nixos-25.11/nixos`

### Notify maintainers

@minijackson 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505553
