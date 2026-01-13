From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cage: Regreet shows title bar and close button
Date: Tue, 13 Jan 2026 05:28:14 +0000
Message-ID: <479576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479576
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Regreet (greetd greeter) has a title bar and close button as if it's a window, when run in cage (the default)

### Steps to reproduce

`programs.regreet.enable = true`

### Expected behaviour

No title bar

### Screenshots

https://github.com/user-attachments/assets/9cf44074-a3bd-4224-8909-050f24918ed3

### Additional context

After a full 6 hours of manual git bisect, I've found the offending commit (this is a compare between the last good and the first bad commits) https://github.com/nixOS/nixpkgs/compare/7dcd75ce9a588009da177cda559afe41d1e630b0...82bdf379b23c77ec0c689c125183b0a8b3ad51fb from #475920 which addresses https://github.com/cage-kiosk/cage/issues/456

Before this change it would flash a title bar for a few ms before hiding

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/dhabsixfwbcvvnhpbncx9mkmj3yj0p5r-source`

### Notify maintainers

@symphorien (cage doesn't have any listed in the package but you authored the change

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479576
