From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbox: tray icon not working
Date: Tue, 05 Aug 2025 13:59:07 +0000
Message-ID: <431176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431176
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When Dropbox starts up, I get this message:

https://github.com/user-attachments/assets/1e8bff28-460d-4064-a264-a933b7167e73

and Dropbox does not appear in my system tray.

The message is odd since `libappindicator` is in [the package dependencies](https://github.com/NixOS/nixpkgs/blob/25.05/pkgs/applications/networking/dropbox/default.nix#L99). The "Learn More" button from the message links to https://help.dropbox.com/installs/dropbox-desktop-app-for-linux#Supported-desktop-environments, which says to install `libappindicator-gtk3` on Linux, which is what `libappindicator` in NixOS is.

### Steps to reproduce

Start up the desktop environment with Dropbox installed.

### Expected behaviour

The Dropbox system tray appears on startup and is usable.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I'm using XFCE and LightDM as my desktop environment.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05.20250801.59e6964`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/086lky2c6izqghqcslgwdjmgc9jkshg0-source`

### Notify maintainers

@ttuegel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431176
