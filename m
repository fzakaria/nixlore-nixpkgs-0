From: "bravely-beep" <bravely-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scribus: Crashes immediately when launched through GNOME
Date: Sat, 07 Feb 2026 13:23:39 +0000
Message-ID: <487961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487961
X-GitHub-Login: bravely-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When launching Scribus through GNOME's shell, it crashes immediately, with the error message:

> Settings schema 'org.gtk.Settings.FileChooser' is not installed

This error happens when launching through GNOME's GUI application launcher, or when launching through GNOME's `ALT + F2` text-based launcher. Launching Scribus through a full *interactive* bash shell does NOT trigger this issue.

### Steps to reproduce

- Install the `scribus` package
- Launch a GNOME desktop environment
- Press `ALT + F2`, type `bash -c "scribus 2> ~/scribus.log"`, then press `Enter`
- Observe that the Scribus loading spash screen appears, followed by a black window, which then closes immediately.
- Open `~/scribus.log` and observe the error message "Settings schema 'org.gtk.Settings.FileChooser' is not installed"

### Expected behaviour

Scribus should launch successfully

### Screenshots

_No response_

### Relevant log output

```console
(scribus:19038): GLib-GIO-ERROR **: 13:21:51.492: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`


### Notify maintainers

@arthsmn 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/487961
