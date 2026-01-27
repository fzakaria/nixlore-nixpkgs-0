From: "danieru-desu" <danieru-desu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc: no file selection dialog with "standard dialogs" set to "xdg desktop portal"
Date: Tue, 27 Jan 2026 22:37:01 +0000
Message-ID: <484558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484558
X-GitHub-Login: danieru-desu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

with qtct option "appearance - standard dialogs" set to "xdg desktop portal", trying to open any file selection dialog in keepassxc silenlty fails: no error messages in gui, nothing in stdout/stderr

### Steps to reproduce

1. set qt platform theme to qt5ct
2. in qt5ct set "appearance - standard dialogs" to "xdg desktop portal" (or do the same using home manager, like i did)
3. launch keepassxc
4. press ctrl+o, click "database - open database" or "database - import - browse..."

### Expected behaviour

file selection dialog appears

### Screenshots

can't really screenshot what doesn't happen

### Relevant log output

```console

```

### Additional context

the flatpak version opens the xdg portal correctly, but it (at least, by default) ignores the host platform settings. there's a workaround for it: not making qt use xdg desktop portal for dialogs, letting applications do whatever they want, but it's not a solution

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251229.89dbf01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rv4z0vd7v0pkadinxd1c1xmd4b850ldr-source`


### Notify maintainers

@SigmaSquadron @ryand56 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484558
