From: "dbdbc" <dbdbc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nautilus: artifacts and crash after update to mesa 25.3.0, also affects other GTK4 applications
Date: Wed, 19 Nov 2025 15:56:24 +0000
Message-ID: <463220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463220
X-GitHub-Login: dbdbc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Black artifacts appear in the Nautilus window, and there are also artifacts in images rendered in nautilus. After a short while, it would stop responding. The error message shown below is displayed in the console.

The bug was probably introduced by the mesa update https://github.com/NixOS/nixpkgs/pull/461866, as everything works as expected in f3f1a9c6f22af87d03f656833b0fb6170518a45c, but the bug does appear in db158cde49d497215d8cfdb273d2163eb1454e9e.

### Steps to reproduce

Open Nautilus, open folders, keep browsing for a short while

### Expected behaviour

Nautilus works as usual

### Screenshots

https://github.com/user-attachments/assets/a8c06b6d-e2d3-4a10-bf85-fc02f017fe49

### Relevant log output
```console
(org.gnome.Nautilus:8917): Gsk-WARNING **: 15:38:12.304: vkWaitForFences(): The logical or physical device has been lost. (VK_ERROR_DEVICE_LOST) (-4)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251115.db158cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`

### Notify maintainers

@vcunat @K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463220
