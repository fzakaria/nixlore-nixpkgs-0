From: "Nazgand" <Nazgand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/services/desktop-managers/plasma6.nix: fwupdmgr should be a required program, but is not.
Date: Fri, 12 Sep 2025 11:43:51 +0000
Message-ID: <442349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442349
X-GitHub-Login: Nazgand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

KDE installs with missing dependencies.

### Steps to reproduce

In configuration.nix, set:
```
services.desktopManager.plasma6.enable = true;
```
### Expected behaviour

KDE should be installed with all dependencies.

### Screenshots

https://github.com/user-attachments/assets/e07db581-b9d1-4295-94c5-bb890d03e14e

### Relevant log output
```console

```
### Additional context

Adding this to configuration.nix solves the problem:
```
services.fwupd.enable = true;
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11pre856926.8eb28adfa3dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0d4yli91f3ccz1jarw47dvd7nqnj0dj1-nixos/nixos`

### Notify maintainers

@K900 @SuperSandro2000 @eclairevoyant

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442349
