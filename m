From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Thu, 04 Dec 2025 09:27:40 +0000
Message-ID: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

FreeCAD 1.0.2 crashes on any file dialog such as Open or Save

### Steps to reproduce

Hit Open icon or Save.


### Expected behaviour

File dialog should open

### Screenshots

_No response_

### Relevant log output

```console
% freecad
FreeCAD 1.0.2, Libs: 1.0.2RUnknown
(C) 2001-2025 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.


(freecad:16107): GLib-GIO-ERROR **: 01:13:47.274: Settings schema 'org.gtk.Settings.FileChooser' is not installed
zsh: trace trap (core dumped)  freecad
```

### Additional context

Seems similar to https://github.com/NixOS/nixpkgs/issues/467263 with associated fix.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.650.8bb5646e0bed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/z1dcmczhn4abgvm94nqmdm1lc4i2df4f-nixos-25.11/nixos`

### Notify maintainers

@LordGrimmauld 
@srounce 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467783
