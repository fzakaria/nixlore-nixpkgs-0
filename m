From: "f1nlay" <f1nlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin-tui: missing .desktop file
Date: Wed, 13 Aug 2025 16:55:29 +0000
Message-ID: <433436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433436
X-GitHub-Login: f1nlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

jellyfin-tui v1.2.4 added a .desktop file (see https://github.com/dhonus/jellyfin-tui/blob/main/src/extra/jellyfin-tui.desktop) to enable visibility in KDE/GNOME application menus. This change does not yet appear to have been carried over into the nixpkgs derivation.

### Steps to reproduce

Install the jellyfin-tui v1.2.4 package and check for visibility in the application menu.

### Expected behaviour

Entry for the .desktop file is correctly created.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250812.005433b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/2fyl9bwhakvmp7gykgv3dhnpvwp9j8mn-source`

### Notify maintainers

@GKHWB - P.S. thank you for all the effort you put into maintaining this package, much appreciated!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433436
