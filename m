From: "ToRRent1812" <ToRRent1812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avidemux: Video preview not visible on wayland
Date: Tue, 23 Sep 2025 22:41:38 +0000
Message-ID: <445657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445657
X-GitHub-Login: ToRRent1812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hello, Avidemux has a bug where video preview is not visible, when running in wayland session. The only workaround for it, is to run application with QT_QPA_PLATFORM=xcb.

Maybe bring that env variable by default into the package just like flatpak version do for convenience.

### Steps to reproduce

Run application within wayland session,
Load video

### Expected behaviour

Functional preview window

### Screenshots

https://github.com/user-attachments/assets/15b57ecd-20cc-4e24-b064-10e183b96649

https://github.com/user-attachments/assets/000ea2e4-bd29-48a7-94c0-ca579d875ca2

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux
copying path '/nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-zen1, NixOS, 25.05 (Warbler), 25.05.809619.d179d77c139e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/5mqslp07ci8a9ycpngrlhknx5qnwrwgi-nixos-25.05.809619.d179d77c139e/nixos`

### Notify maintainers

@abbradar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445657
