From: "Wlnfr" <Wlnfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brave: Some text is not rendering
Date: Thu, 06 Nov 2025 12:20:58 +0000
Message-ID: <459131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459131
X-GitHub-Login: Wlnfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

As per title, some text, specifically japanese, chinese and korean characters, do not render at all, regardless of website. This happened after updating brave to 1.84.132.

### Steps to reproduce

1. Open brave
2. Open https://en.wikipedia.org/wiki/Japanese_Wikipedia
3. See that japanese characters are invisible

### Expected behaviour

Characters render correctly instead of being invisible

### Screenshots

https://github.com/user-attachments/assets/b2f12f9c-bb47-424d-9744-8a56e9473ddd
https://github.com/user-attachments/assets/77ef6cd2-dc38-4109-ab17-c2a66c5317a8

### Relevant log output
```console

```
### Additional context

I have tried running it as another user, which led to same behavior, so it's not a user configuration. Just to be sure, I also started up a NixOS VM and only installed brave there and was able to reproduce the bug. Just in case it is relevant, I'm running KDE Plasma 6.

I think it might be a dependency issue(don't quote me on that though), since official brave flatpak works as intended. As does the official .deb package that I installed in Linux Mint VM. Though I did find this [issue](https://github.com/brave/brave-browser/issues/50684) on brave github, which might be the same issue, but OP there is using Arch.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.05 (Warbler), 25.05.812242.3de8f8d73e35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/yzr20m248p468rli3qs426pvbjfm6mam-nixos-25.05/nixos`

### Notify maintainers

@uskudnik @rht @JeffLabonte @nasirhm @buckley310 @matteo-pacini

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
GitHub: https://github.com/NixOS/nixpkgs/issues/459131
