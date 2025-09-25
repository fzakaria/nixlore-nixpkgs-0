From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.calligra: crashes on launch
Date: Thu, 25 Sep 2025 04:14:24 +0000
Message-ID: <445940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445940
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Attempting to run calligra fails, with it complaining about missing modules

### Steps to reproduce

```
❯ nix run nixpkgs#kdePackages.calligra
QQmlApplicationEngine failed to load component
qrc:/qt/qml/org/kde/calligra/Main.qml:9:1: module "org.kde.kirigamiaddons.components" is not installed
qrc:/qt/qml/org/kde/calligra/Main.qml:8:1: module "org.kde.kirigamiaddons.delegates" is not installed
```

### Expected behaviour

It launches

### Screenshots

_No response_

### Relevant log output

```console
❯ nix run nixpkgs#kdePackages.calligra
QQmlApplicationEngine failed to load component
qrc:/qt/qml/org/kde/calligra/Main.qml:9:1: module "org.kde.kirigamiaddons.components" is not installed
qrc:/qt/qml/org/kde/calligra/Main.qml:8:1: module "org.kde.kirigamiaddons.delegates" is not installed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOwOS, 25.11 (Xantusia), 25.11.20250918.0147c2f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - nixpkgs: `/nix/store/wn3wblni1cm7plb1dvakqcmr31szqdgn-source`

### Notify maintainers

@ebzzry @zraexy @SigmaSquadron @ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445940
