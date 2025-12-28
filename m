From: "nurelin" <nurelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: factor-lang: Vocabulary Index is broken
Date: Sun, 28 Dec 2025 19:23:06 +0000
Message-ID: <474869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474869
X-GitHub-Login: nurelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

One of the strong points of factor to me is the ability to look into the vast list of bundled packages in the documentation tool.

Some times ago, the Vocabulary index page became nearly empty.

### Steps to reproduce

1. `nix run nixpkgs#factor-lang`
2. Click on "Help"
3. Click on "Vocabulary Index"
4. The page is mostly empty

### Expected behaviour

The page should have the list of the vocabularies for each vocab roots.

### Screenshots

https://github.com/user-attachments/assets/fe84af52-9c7d-4d17-8fbb-a342e2a317cb

Current Page

https://github.com/user-attachments/assets/40682f8b-e5ec-4773-bdfb-278fb1cb9f65

Fixed Page

### Relevant log output
```console

```
### Additional context

The issue seems to stem from moving the folders containing the vocabularies to symlinks, which the vocab-loader seems not ready to deal with.

[This commit](https://github.com/NixOS/nixpkgs/commit/f9cfa9c2f4fd2295a4956f216fb9d3d804705b9b) fixes it.
We lose the symlinks but the original discoverability is back.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251130.8bb5646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nurelin/.config/nix/nix.conf:/nix/store/sx22rnv2lmbq7f4dj7ynqg92175j0xxf-plasma-workspace-6.5.3/etc/xdg/nix/nix.conf:/nix/store/rlv9zj5ybd89n6iz1zbz6cmzd9ifqmsr-kglobalacceld-6.5.3/etc/xdg/nix/nix.conf:/nix/store/ka811pcnprwi3llfkkvmpinwz1ljh52x-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/nurelin/.config/kdedefaults/nix/nix.conf:/nix/store/sx22rnv2lmbq7f4dj7ynqg92175j0xxf-plasma-workspace-6.5.3/etc/xdg/nix/nix.conf:/nix/store/rlv9zj5ybd89n6iz1zbz6cmzd9ifqmsr-kglobalacceld-6.5.3/etc/xdg/nix/nix.conf:/nix/store/ka811pcnprwi3llfkkvmpinwz1ljh52x-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/nurelin/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nurelin/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/nurelin/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nurelin/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nurelin/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg6pv5f01vj5w6k7scy2zfvnkcgbifcw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source`

### Notify maintainers

@vrthra @spacefrogg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474869
