From: "heilkn" <heilkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freecad: Crashes when opening Color Picker
Date: Tue, 12 May 2026 22:55:37 +0000
Message-ID: <519574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519574
X-GitHub-Login: heilkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Hi, this is a regression of #179228. Freecad 1.1.0 from 25.11 crashes when opening a color picker. When I add wrapGAppsHook3 to nativeBuildInputs of the package, the crash goes away and the color picker can be used.

Kind regards

### Steps to reproduce

- Run FreeCAD
- Select BIM workbench
- In the menu, select Manage -> BIM Setup
- Click on a color to open the color picker

### Expected behaviour

The color picker is shown and the user is able to select a color.

### Screenshots

https://github.com/user-attachments/assets/a9b7299f-4c9e-4fa4-aeee-56b72fa3c5c2

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.20260510.8fd9daa`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.5`
- nixpkgs: `/nix/store/43jk2n1njqk5hqb043r6rhjriav6fyb2-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/519574
