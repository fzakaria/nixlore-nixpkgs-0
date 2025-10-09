From: "cnf" <cnf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KiCAD: renamed step to stpz breaks interoperability with other OS versions
Date: Thu, 09 Oct 2025 09:11:35 +0000
Message-ID: <450219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450219
X-GitHub-Login: cnf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The [libraries](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/applications/science/electronics/kicad/libraries.nix#L28) nix file compresses all the .step files, and removes the originals. The effect of this is that KiCAD projects created on NixOS don't show models when shared with other people.

### Steps to reproduce

- Install KiCAD
- Created a PCB
- share KiCAD project with someone not on nixos and have them open it.
- The 3D view on their version won't show any of the 3d models.

### Expected behaviour

I expect projects I create in KiCAD to work on other installs of KiCAD, as is.

### Screenshots

https://github.com/user-attachments/assets/f806b1c6-8a1e-45d3-b736-8e36d3d4707e

### Relevant log output
```console

```
### Additional context

Please remove this, or at least make it a configuration option.

I am trying to cooperate on several projects, and whenever I share something, none of the 3d models show up.
And when I open theirs, the same thing happens.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.05 (Warbler), 25.05.20250920.b2a3852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-24.11, nixos-hardware, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/x06djk7jw02qb6y8fxd0mjgaksw2kd9n-source`

### Notify maintainers

@evils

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450219
