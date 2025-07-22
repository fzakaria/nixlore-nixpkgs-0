From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell-extensions: Missing data files for classic mode
Date: Tue, 22 Jul 2025 07:29:52 +0000
Message-ID: <427376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427376
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

GNOME Classic is a session type that enables a set of extensions (apps-menu, places-menu, launch-new-instance, window-list) and configuration tweaks to provide a more traditional desktop environment.

The Nix gnome-shell-extensions package currently installs the requisite extensions, but it doesn't currently install the data files (.desktop session, .json mode file, and gschema override) to enable selecting the GNOME Classic session at the login screen.

These can be enabled during the build of the package by passing `-Dclassic_mode=true` to meson. Please consider enabling this option—either by default or optionally—so that those who want to use the GNOME Classic session can do so.

Thanks!

(See also this [discourse thread](https://discourse.nixos.org/t/how-to-enable-gnome-classic/63166))

### Steps to reproduce

1. Enable GNOME and install gnome-shell-extensions
2. See that there is a GNOME, but no GNOME Classic, option among the session types available in GDM

### Expected behaviour

GNOME Classic is also available to select.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.803751.88331c17ba43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05"`
 - channels(rkjnsn): `"nixos-22.05-22.05, nixos-unstable"`
 - nixpkgs: `/nix/store/s9wlcf2v8kyx1lj16rg9idvghnhpd034-nixos-25.05/nixos`

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427376
