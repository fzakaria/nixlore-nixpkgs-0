From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.okular: extremely pixelated custom stamps
Date: Tue, 23 Dec 2025 14:05:41 +0000
Message-ID: <473586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473586
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When you insert a custom stamp in a PDF document, the image is extremely downsampled.

### Steps to reproduce

1. Define a custom annotation of type "stamp" pointing to a "decent" resolution PNG image (e.g., 300 DPI).
2. Insert your custom annotation image in a PDF document.

### Expected behaviour

The image is inserted at the native size, or at "reasonable" resolution.

### Screenshots

Original image at 300 DPI
Upper text is part of the original PDF.

https://github.com/user-attachments/assets/54a331f8-1eff-480d-b959-529e00af25e6

### Relevant log output
```console

```
### Additional context

I've found an upstream bug report that may be relevant https://bugs.kde.org/show_bug.cgi?id=370382

Note however that, while this issue was opened in 2016. Up to nixos-25.05 the inserted image was good enough for me. But now it's just unusable.

ChatGPT believes that inserting the image at a higher zoom level should help. This is not the case today.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.1734.c8cfcd6ccd42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(beffa): `""`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/cyhkpcc06gv501j5780x3spgwk5d8blw-nixos-25.11/nixos`

### Notify maintainers

@NixOS/qt-kde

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473586
