From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yofi: cannot load default font noto-fonts face index is larger than the number of faces in the font
Date: Wed, 16 Jul 2025 09:25:50 +0000
Message-ID: <425735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425735
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Running `yofi -v`, no fonts are displayed only squares characters.

### Steps to reproduce

I added yofi to the list of my Home Manager packages, but it would be the same as to install it, or using `nix-shell -p yofi`

### Expected behaviour

Should work and display proper fonts

### Screenshots

https://github.com/user-attachments/assets/624ee17c-6367-404f-97d8-c23c3571ce26

### Relevant log output
```console
2025-07-16T09:09:42.889279577Z[yofi::font::fdue][DEBUG] cannot load default font at /nix/store/s8il1dnfb61n7758qbipakk7nvyxydq7-noto-fonts-2025.04.01/share/fonts/noto/NotoSerifGurmukhi[wght].ttf: The face index is larger than the number of faces in the font.
```
### Additional context

I've seen no issue upstream about this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.05 (Warbler), 25.05.805977.88983d4b665f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/jcz12r0yb5xkqjaa1a4lmvka01mqh6br-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/2i60jxlxjmkwr4j54c89jhh4971q4d84-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/is6yw8xdxbh0pxj7km6ckfh32nxvikmq-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/j28p25xi1gk0hmp3di44yn3qnh4n42n3-lix-2.93.2/share`
 - nixpkgs: `/nix/store/5xi72hx0kdmcv07al784wlhvi2iili6a-source`

### Notify maintainers

@RaySlash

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425735
