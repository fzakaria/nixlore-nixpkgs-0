From: "r3quisitevariety" <r3quisitevariety@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki: launching results in black screen x86_64 linux
Date: Wed, 08 Jul 2026 19:35:09 +0000
Message-ID: <539697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539697
X-GitHub-Login: r3quisitevariety
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

launching anki results in a black screen; top header bar & notifications are still available

### Steps to reproduce

1. nix-shell -p anki /  build nixpkgs w/ anki to d407951447dcd00442e97087bf374aad70c04cea
2. open anki

### Expected behaviour

anki would show its full interface instead of a black screen

### Screenshots

https://github.com/user-attachments/assets/2d042946-180b-4ce6-8c07-0a9c689c0324

### Relevant log output
```console

```
### Additional context

- i have an rtx 4060 on an acer nitro 5 laptop  with prime offload; dotfiles are on my github profile.
- nix-shell -p anki seems to work with nixpkgs 567a49d1913ce81ac6e9582e3553dd90a955875f — (~2 weeks old at the time of writing this); newer commits seem to break it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/requisite/.config/nix/nix.conf:/home/requisite/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/requisite/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/requisite/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/requisite/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/requisite/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vjdi2nfyh74xnych9c6hk51il4jch2c6-lix-2.95.2/share`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

@euank
@JuneStepp
@oxij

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539697
