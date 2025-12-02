From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: easyeffects: crashes when it opens file picker
Date: Tue, 02 Dec 2025 20:58:57 +0000
Message-ID: <467263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467263
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

easyeffects on gnome crashes when opening file picker

### Steps to reproduce

- install easyeffects
- go to effects
- add new effect
- choose equalizer
- in the bottom right corner click on the three dots button
- click Import APO
- crash

### Expected behaviour

It should not crash

### Screenshots

_No response_

### Relevant log output

```console
(easyeffects:13973): GLib-GIO-ERROR **: 22:50:38.057: Settings schema 'org.gtk.Settings.FileChooser' is not installed
fish: Job 1, 'easyeffects' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

### Additional context

I'm on Gnome

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11.20251130.8bb5646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source`

### Notify maintainers

@getchoo @Aleksanaa @Gliczy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467263
