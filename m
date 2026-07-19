From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qbittorrent: Incorrectly displayed theme after #534570
Date: Sun, 19 Jul 2026 20:04:06 +0000
Message-ID: <543610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543610
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`qbittorrent` has started displaying the theme incorrectly.

I successfully bisected the bug to #534570, but pinpointing the certain commit proved problematic.
Perhaps the issue is a Qt update.

### Steps to reproduce

1. Start `qbittorrent`

### Expected behaviour

`qbittorrent` should display the Breeze theme (the default one) correctly.

### Screenshots

https://github.com/user-attachments/assets/07bd9108-0404-4518-b522-2dbb9ee4324a

### Relevant log output
```console

```
### Additional context

Perhaps, related issue #543432. During bisection, `megasync` issue either occurred simultaneously with `qbittorrent`, or was absent simultaneously with `qbittorrent`, which led me to believe it was a general issue related to Qt (both use Qt).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-zen1, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`
 - desktop environment: KDE Plasma 6 + Breeze Theme

### Notify maintainers

@Anton-Latukha @kashw2

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543610
