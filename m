From: "3333juul" <3333juul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: Declared folders aren't added
Date: Wed, 23 Jul 2025 14:02:37 +0000
Message-ID: <427756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427756
X-GitHub-Login: 3333juul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I create a new folder declaratively in the syncthing config like this:
```nix
          "s21/photoroom" = {
            path = "${homeDir}/syncthing/s21/photoroom";
            devices = ["s21"];
            id = "s21-photoroom";
            versioning = {
              type = "simple";
              params.keep = 10;
            };
          };

```
It adds a new package when I rebuild, but the gui doesn't show any folder. Only devices are added declaratively.

https://github.com/user-attachments/assets/2540c286-719d-4017-a7a1-0c077811cf80

https://github.com/user-attachments/assets/2890e154-5ab5-45c4-bdc5-f146b72d6fed

### Steps to reproduce

1. Declare syncthing folders in your nixos config
2. Rebuild
3. Open syncthing gui

### Expected behaviour

Folders should be added automatically if declared in the config

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427756
