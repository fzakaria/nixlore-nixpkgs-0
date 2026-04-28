From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: faugus-launcher: winetricks launched through the program won't start
Date: Tue, 28 Apr 2026 16:52:56 +0000
Message-ID: <514470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514470
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When starting `winetricks` through `faugus-launcher` GUI for prefixes managed by it, the program spawns a terminal displaying what's happening which crashes soon after, not launching `winetricks` at all. The bug has been a thing since at least early December 2025 for me.

### Steps to reproduce

- Run `faugus-launcher` to open the GUI
EITHER
- Open settings (gear icon)
- Press `Winetricks` button in `Default Prefix Tools` section
OR
- Add a new program to `faugus-launcher` (plus icon, requires a dummy .exe file) which creates a wine prefix for that program
- Open that prefix's settings
- Press `Winetricks` button there

### Expected behaviour

`winetricks` opens and runs successfully when launched from `faugus-launcher` GUI.

### Screenshots

https://github.com/user-attachments/assets/03d70cce-8be9-4c45-8585-a8937e785d09

### Additional context

The terminal spawned by `faugus-launcher` when running `winetricks` instantly closes and I don't know how to capture the logs from it, so all I have is a screenshot from a screen recording captured above, sorry for that.

I also tried the new version from this PR and it did not fix the issue: https://github.com/NixOS/nixpkgs/pull/508497

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source`

### Notify maintainers

@RoGreat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514470
