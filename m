From: "Apollo-sudo767" <Apollo-sudo767@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Niri won't launch from login manager
Date: Fri, 01 Aug 2025 21:43:06 +0000
Message-ID: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230
X-GitHub-Login: Apollo-sudo767
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Niri will not *correctly launch from gdm or greetd, but will launch from tty. After launch from a login manager, it will show a black screen, and no interface will be visible. Upon launching from tty, niri works as expected.

### Steps to reproduce

programs.niri.enable = true;

services.greetd.enable = true; / services.displayManager.gdm.enable = true;

& launching from either login manager

### Expected behaviour

After launching from a login manager, niri is supposed to show an image and keep monitors on./

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixos-unstable, nixpkgs"`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430230
