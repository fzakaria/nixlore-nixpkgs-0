From: "novahahn" <novahahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris: Wrong "Manage Versions" icon
Date: Tue, 19 Aug 2025 20:11:33 +0000
Message-ID: <435087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435087
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The button to manage wine versions is too big (and ugly) due to having the wrong icon. This also means the "Wine" entry in the sidebar growth when selected or hovering over it, shifting everything below downwards. This does not happen when installing Lutris from Flatpak

### Steps to reproduce

1. Open Lutris
2. Select or hover over "Wine" in the sidebar

### Expected behaviour

The icon is small and matches the theme, the "Wine" entry stays as small as the others

### Screenshots

https://github.com/user-attachments/assets/f374e290-2374-4d11-b62a-d73c31eb9a0e

In contrast, the flatpak version:

https://github.com/user-attachments/assets/242c8742-f29e-4ab8-97c9-ef641b95139d

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.05 (Warbler), 25.05.808437.48f4c982de68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/0kxzj82jdddmbbjykgpmrwzvkyv36qn1-nixos-25.05/nixos`

### Notify maintainers

@Madouura @Steinhagen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/435087
