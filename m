From: "RogueOneEcho" <RogueOneEcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_caesura_0.26.0_=E2=86=92_0.27.0?=
Date: Thu, 26 Feb 2026 09:43:01 +0000
Message-ID: <494308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494308
X-GitHub-Login: RogueOneEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

caesura

### Upstream version

0.27.0

### Nixpkgs version

0.26.0

### Changelog

https://github.com/RogueOneEcho/caesura/releases/tag/v0.27.0

### Additional context

I'm the maintainer of [caesura](https://github.com/RogueOneEcho/caesura) but not overly familiar with nix so happy to let the community continue to maintain the package here.

Three changes in the latest release (`v0.27.0`) will affect the nix package.


1. It's now recommended to use SoX_ng as sox is no longer maintained.

I couldn't find SoX_ng on nix so you may need to:

- [ ] Add SoX_ng to NixOS/nixpkgs

Docs:
- https://codeberg.org/sox_ng/sox_ng
- https://codeberg.org/sox_ng/sox_ng/wiki/Distros

I managed to get a nix package working for `caesura`:

https://github.com/RogueOneEcho/nix/blob/main/pkgs/sox-ng.nix

But a true nix package probably needs to stick more closely to the official build instructions


2. `caesura` test logic now generates samples instead of downloading. Therefore:

- [ ] All tests can now be run

3. Removed dependencies

- [ ] Remove`eyed3`, `intermodal`, `imagemagick` from deps

I've  written this nix flake that seems to work so could be used as a template for updating the NixOS/nixpkgs package:

https://github.com/RogueOneEcho/nix/blob/main/pkgs/caesura.nix

Docs: https://github.com/RogueOneEcho/caesura/blob/main/docs/INSTALL.md#nix-linux-and-macos

### Notify maintainers

@ambroisie 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494308
