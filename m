From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkvtoolnix: opening file chooser leads to crash
Date: Tue, 18 Nov 2025 22:19:55 +0000
Message-ID: <463016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463016
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When attempting to open the file chooser to select a file, MKVToolNix crashes.

### Steps to reproduce

1. Open MKVToolNix
2. Open file picker (e.g. by secondary click, "Add files")

### Expected behaviour

The file picker should open.

### Screenshots

_No response_

### Relevant log output

```console
(mkvtoolnix-gui:8227): GLib-GIO-ERROR **: 22:05:24.454: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Trace/breakpoint trap      (core dumped) mkvtoolnix-gui
```

### Additional context

This is occurring after updating to GNOME 49. The issue was observed on MKVToolNix 95.0 and 96.0, and I have also reproduced it on 92.0, so the GNOME update seems to be ostensibly responsible.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11pre897910.89c2b2330e73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nwkl6qniwivgslnp5mg4mj1m0aagpm25-nixos/nixos`

### Notify maintainers

@codyopel @rnhmjoj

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463016
