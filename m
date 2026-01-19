From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MakeMKV: does not launch with application icon
Date: Mon, 19 Jan 2026 08:15:33 +0000
Message-ID: <481571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481571
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When I launch MakeMKV, either via the command-line (`makemkv`) or through the Gnome application launcher, it does not receive an application icon, and the tooltip displays the application name as "Unknown".

In addition, I am unable to set desktop rules based on the application's presence, eg making my system stay awake when it is running.

### Steps to reproduce

1. Launch MakeMKV
2. Mouse-over the application from the overview

### Expected behaviour

The application has the correct icon.

### Screenshots

https://github.com/user-attachments/assets/8d759826-64f4-4ec2-83b2-b9acb9064f63

### Relevant log output
```console

```
### Additional context

* When I run with `QT_QPA_PLATFORM=wayland` set, the application gets the correct desktop icon, but has the wrong window decorations (Gnome moment).
* When I run on Cosmic desktop, it works correctly.
* This bug is not present on other operating systems (tested Fedora Linux)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 25.11 (Xantusia), 25.11.4137.72ac591e7370`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/nwbr6isrb4s3gki4q52r2s2xw0bzqy66-nixos-25.11/nixos`

### Notify maintainers

@jchv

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481571
