From: "gabbieblue" <gabbieblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: owncloud-client: crashes with error module "kvantum" is not installed
Date: Thu, 29 Jan 2026 17:18:16 +0000
Message-ID: <485088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485088
X-GitHub-Login: gabbieblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`owncloud-client` refuses to launch, returning the following error in a popup window:
```
QList(qrc:/qt/qml/org/ownCloud/gui/qml/
AccountBar.qml: module "kvantum" is not installed)
```
I would just downgrade to the stable version, but owncloud explicitly does not support this, and since at first glance this looks like a dependency issue I decided to make an issue here, sorry if its the wrong place!

### Steps to reproduce

Open owncloud from the unstable branch.

### Expected behaviour

`owncloud-client` opens without crashing

### Screenshots

https://github.com/user-attachments/assets/1f08da5c-fa82-4a69-a41f-26009945dfdf

### Relevant log output
```console
gui.main: Using "en_Latn_GB" translation "en_US"
gui.main: Could not load qtkeychain translations
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

@qknight  @hellwolf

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485088
