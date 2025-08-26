From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/steam: cursor theme is not passed through to steam
Date: Tue, 26 Aug 2025 21:37:08 +0000
Message-ID: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

By default, steam is unable to find the cursor theme in its environment, and falls back to a very tiny default xcursor.

### Steps to reproduce

1. Enable Steam with `programs.steam.enable=true;`
2. Add a cursor theme to `environment.systemPackages`, and enable it (eg. using Refine or Gnome Tweaks in gnome)
3. Open Steam, and see that after moving the cursor over certain parts of the window, the cursor reverts to a very tiny default cursor

### Expected behaviour

Steam should be able to pick up cursor themes automatically

### Screenshots

https://github.com/user-attachments/assets/875a2516-a926-43c4-90df-312f2e26714f

### Relevant log output
```console

```
### Additional context

This can be fixed by also adding the cursor theme to `programs.steam.extraPackages`, but it'd be nice if this could "just work"

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`

### Notify maintainers

@Atemu
@k900
@mkg20001
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437281
