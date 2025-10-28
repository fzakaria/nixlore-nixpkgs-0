From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wallpaper-engine-plugin: Crashes plasmashell upon use
Date: Tue, 28 Oct 2025 23:56:28 +0000
Message-ID: <456617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456617
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

As of plasma 6.5 and QT 6.10 this plugin completely breaks plasmashell. If added and turned on inside the normal wallpaper menu, plasma shell crashes and restarts to it's previous state. If previously added and configured in a plasma 6.4.5 install it stops plasmashell from being able to launch entirely and breaks most desktop functionality.

### Steps to reproduce

1. Install the plugin
2. Go to wallpaper and desktop configuration
3. Swap the wallpaper type to wallpaper engine

### Expected behaviour

The wallpaper type should properly swap to wallpaper engine and the plugin should not crash plasma

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This plugin is almost definitely abandoned, so any fixes will have to be just more patches upon patches within nixpkgs, essentially maintaining our own version of upstream. I am not entirely clear on the processes dealing with upstream abandonment

### System metadata


- system: "x86_64-linux"
- host os: Linux 6.17.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a
- multi-user?: yes
- sandbox: yes
- version: nix-env (Nix) 2.31.2
- channels(root): "nixos-24.05"
- nixpkgs: /nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source

### Notify maintainers

@Sicheng-Pan 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456617
