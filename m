From: "devnewton" <devnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tiled: nix version cannot load asesprite images
Date: Wed, 26 Aug 2026 06:59:08 +0000
Message-ID: <556653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556653
X-GitHub-Login: devnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The tiled map editor 1.12.1 can load asesprite images for tilesets.

It works with the appimage version, but not with the nix package.

I suspect this is due to a missing library in qt plugins path: https://github.com/mapeditor/qaseprite

### Steps to reproduce

Launch tiled, open a tmx map with ase tilesets like the one in temple.zip.

Tiled will not be able to load the ase images.

[temple.zip](https://github.com/user-attachments/files/31451513/temple.zip)

### Expected behaviour

Tiled should be to load the ase images.

### Screenshots

https://github.com/user-attachments/assets/a6b58aca-29a9-4c5d-94e7-47df0ca90c7e

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.41, NixOS, 26.05 (Yarara), 26.05.6693.6d65bfc1bcef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/slnkcqkj6vp79m0i62rcc0k6zk2r8igz-nixos-26.05/nixos`

### Notify maintainers

@dywedir @ryan4yin
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556653
