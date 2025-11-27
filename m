From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-keyboard: broken KCM
Date: Thu, 27 Nov 2025 19:43:18 +0000
Message-ID: <465720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465720
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The KCM for the newly added plasma-keyboard package doesn't load properly and instead displays the error:
```
Error loading QML file.

qrc:/kcm/kcm_plasmakeyboard/main.qml:17 Type LocaleSelectorListView unavailable
qrc:/kcm/kcm_plasmakeyboard/LocaleSelectorListView.qml:12 module "QtQuick.VirtualKeyboard.Settings" is not installed
qrc:/kcm/kcm_plasmakeyboard/LocaleSelectorListView.qml:11 module "QtQuick.VirtualKeyboard" is not installed
```

My current workaround is to manually edit the config file `~/.config/plasmakeyboardrc`.

### Steps to reproduce

1. Open Plasma settings
2. Go to the "On-Screen Keyboard" settings
3. The KCM is broken

### Expected behaviour

The KCM should show locale and other settings for plasma-keyboard, and it works in Arch Linux

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251124.5ae3b07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/g02rq8ap30x3fp8zrz07ip5v1s0pzidn-source`

### Notify maintainers

@K900 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465720
