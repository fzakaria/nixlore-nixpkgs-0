From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moonlight-qt: does not launch
Date: Sat, 09 Aug 2025 10:01:05 +0000
Message-ID: <432224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432224
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Moonlight does not launch. I am running Tahoe but homebrew has the same version (6.1.0) and that launches.

### Steps to reproduce

1. `home.packages = [pkgs.moonlight+qt]`
2. Launch.

### Expected behaviour

Expected app to launch, instead presumably crashes.

### Screenshots

_No response_

### Relevant log output

```console
00:00:00 - SDL Info (0): Compiled with SDL 2.32.56
00:00:00 - SDL Info (0): Running with SDL 2.32.56
00:00:00 - Qt Info: No translation available for "en_CA"
00:00:00 - Qt Warning: QQmlApplicationEngine failed to load component
00:00:00 - Qt Warning: qrc:/gui/main.qml:2:1: module "QtQuick.Controls" plugin "qtquickcontrols2plugin" not found
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/l98x43ylm65fckcml3fmcsxlyf748qkc-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@azuwis @zmitchell 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432224
