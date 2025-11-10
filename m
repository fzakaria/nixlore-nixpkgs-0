From: "MAOUnoMUSUME" <MAOUnoMUSUME@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haruna: fails to launch
Date: Mon, 10 Nov 2025 22:35:01 +0000
Message-ID: <460491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460491
X-GitHub-Login: MAOUnoMUSUME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Haruna fails to launch.
It is missing a dependency on `kdePackages.kitemmodels`.

### Steps to reproduce

Launch haruna.

### Expected behaviour

Launching.

### Screenshots

_No response_

### Relevant log output

```console
unknown() : QIODevice::read (QProcess): device not open

unknown() : QQmlApplicationEngine failed to load component

unknown() : qrc:/qt/qml/org/kde/haruna/qml/Main.qml:214:9: Type SelectActionPopup unavailable

unknown() : qrc:/qt/qml/org/kde/haruna/qml/Haruna/Components/SelectActionPopup.qml:14:1: module "org.kde.kitemmodels" is not installed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20251108.b6a8526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/js3h59i67va69xbf90pdvcabd0ddqkcg-source`


### Notify maintainers

@jojosch 
@kashw2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460491
