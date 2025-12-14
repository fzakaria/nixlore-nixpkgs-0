From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive: GLib-GIO-ERROR **: 10:25:52.853: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Sun, 14 Dec 2025 09:35:54 +0000
Message-ID: <470670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470670
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Kdenlive works well, except inability to save the project. Filechooser never appear and program hangs. 

Console says : 
```sh
(kdenlive:11323): GLib-GIO-ERROR **: 10:25:52.853: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

### Steps to reproduce

- Create a new project
- Try to save it

### Expected behaviour

A file chooser window should open to select a location and filename to save

### Screenshots

_No response_

### Relevant log output

```console
(kdenlive:11323): GLib-GIO-ERROR **: 10:25:52.853: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.11, NixOS, 25.11 (Xantusia), 25.11.20251209.09eb77e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/wdqrnd6fkxdsf4xn2kkfa8f42shfw0i3-source`


### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SCOTT-HAMILTON @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg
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
GitHub: https://github.com/NixOS/nixpkgs/issues/470670
