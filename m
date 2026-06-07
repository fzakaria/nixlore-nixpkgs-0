From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-desktop: Refusing to evaluate with Electron version 39.8.10 is EOL
Date: Sun, 07 Jun 2026 11:26:39 +0000
Message-ID: <529107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529107
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Deprecated 25.11
- Should be also relevant to Stable (26.05)

### Describe the bug

       error: Refusing to evaluate package 'electron-39.8.10' in /nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source/pkgs/development/tools/electron/binary/generic.nix:50 because it is marked as insecure

       Known issues:
        - Electron version 39.8.10 is EOL

### Steps to reproduce

add bitwarden-desktop to packages, and rebuild with the latest nixpkgs

### Expected behaviour

rebuild-switch is possible

### Additional context

- https://github.com/NixOS/nixpkgs/issues/528213
- https://github.com/NixOS/nixpkgs/pull/521310
- https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/bi/bitwarden-desktop/package.nix#L8
- https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/bi/bitwarden-desktop/package.nix#L8

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.91, NixOS, 25.11 (Xantusia), 25.11.20260526.25f5383`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/cckbw1nrhmgbagsdbv976fb5wm3ssqcb-source`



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
GitHub: https://github.com/NixOS/nixpkgs/issues/529107
