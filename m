From: "neonvoidx" <neonvoidx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spicetify-cli: Issue with 2.44+ with spicetifyWrapper.js
Date: Fri, 10 Jul 2026 15:28:03 +0000
Message-ID: <540406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540406
X-GitHub-Login: neonvoidx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

spicetify-cli 2.44+ now needs additional arguments and build configuration due to https://github.com/spicetify/cli/issues/3888

Example fix I had to workup to fix spicetify-nix https://github.com/Gerg-L/spicetify-nix/pull/371/changes#diff-891141901bd19f325e188a34cb177833bca966888714070e76e98e3e702863a1

Currently without this fix, spicetify loads to a blank home page and is non interact able or usable

### Steps to reproduce

1. use spicetify-cli v 2.44+ (currently in nixos-unstable)
2.  load spotify with spicetify, or use spicetify-nix flake with nixpkgs following nixos-unstable
3. See blank homepage

### Expected behaviour

Spotify loads normally and can play music

### Screenshots

https://github.com/user-attachments/assets/e71427da-9efd-4483-926b-5b0c2048bbb4

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2-zen1, NixOS, 26.11 (Zokor), 26.11.20260708.0bb7ec5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/gdsajkamj68va7gl12sdqj4q562jg6rm-source`

### Notify maintainers

@Gerg-L
@mdarocha

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540406
