From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: DNS over TLS broken in 257.8
Date: Thu, 04 Sep 2025 07:13:27 +0000
Message-ID: <440073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440073
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

#433546 introduced [this systemd bug](https://github.com/systemd/systemd/issues/38509) into 25.05, breaking DNS over TLS with systemd-resolved. Would is be possible to revert the breaking commit (see for example [Arch Linux](https://gitlab.archlinux.org/archlinux/packaging/packages/systemd/-/commit/708341117f73a9beba55635c428adb3e870d90e2)) until the next systemd version makes it into 25.05?


### Steps to reproduce

- Enable DoT in systemd-resolved (`services.resolved.dnsovertls = "true";`)
- Observe DNS not working

### Expected behaviour

DNS does not break with DoT enabled

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.20250831.b4c2c57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/cz4wwkxa82ssmg75z43xx0wy44xx68hp-source`


### Notify maintainers

@philiptaron @MisileLab 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440073
