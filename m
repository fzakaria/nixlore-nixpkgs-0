From: "Bingo90" <Bingo90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noto-fonts: Duplicate Noto Sans Font causes bold font to be too bold
Date: Sun, 25 Jan 2026 21:07:10 +0000
Message-ID: <483762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483762
X-GitHub-Login: Bingo90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

There's duplicate Noto Sans fonts that cause the bold version to become too bold.
This issue was also found in Fedora: https://discuss.kde.org/t/bold-font-has-become-too-bold-in-kde-plasma-6/15539/2
but the issue could be fixed by disabling the font, which isn't possible with Plasma's Font Manager when using NixOS.

### Steps to reproduce

Install NixOS with KDE Plasma

### Expected behaviour

Screenshot of how it's supposed to look is below.

### Screenshots

Example
https://github.com/user-attachments/assets/b38b314c-312c-49ec-a13d-177b784efa60
Path of the duplicate font
https://github.com/user-attachments/assets/3737e46e-038d-4272-ba40-940436c8834b
Path of the duplicate font (Italic)
https://github.com/user-attachments/assets/d15e9124-a31a-4379-a708-08b3dd17a351
Bottom of the Noto Sans variations list, duplicate variants visible here:
https://github.com/user-attachments/assets/bc44ef0d-f732-4cda-af63-3465b1096351
This is how the bold version is supposed to look:
https://github.com/user-attachments/assets/cf948850-7a66-4a21-9efe-559602b6d98f

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 25.11 (Xantusia), 25.11.4506.078d69f03934`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/szmqghdws97jkwl4sszqwpfp03bcmya6-nixos-25.11/nixos`

### Notify maintainers

@Mathnerd314 @emilazy @jopejoe1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483762
