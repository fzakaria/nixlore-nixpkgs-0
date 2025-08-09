From: "Isomorph70" <Isomorph70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tuxtype: font/letter mixup in tuxtype
Date: Sat, 09 Aug 2025 14:23:12 +0000
Message-ID: <432275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432275
X-GitHub-Login: Isomorph70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

It seems like the font is messed up in the gameplay. If you look at the letters in the game, they are messed up and not recognizable, making the game unplayable.

### Steps to reproduce

Tuxtype is just included in my  configuration.nix file.

[shs@cynix:~]$ which tuxtype
/run/current-system/sw/bin/tuxtype

[shs@cynix:~]$ ls -l /run/current-system/sw/bin/tuxtype
lrwxrwxrwx 1 root root 69 Jan  1  1970 /run/current-system/sw/bin/tuxtype -> /nix/store/6g347iqbqhk087svmibj4yfdi54qh4fd-tuxtype-1.8.3/bin/tuxtype

### Expected behaviour

Recognizeable letters in game play.

### Screenshots

https://github.com/user-attachments/assets/b12bd1f1-881c-42bb-b586-27e248d13bc0

https://github.com/user-attachments/assets/7eb72d31-8ff4-4a76-9dd4-9e839725fe65

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

these 5 paths will be fetched (0.69 MiB download, 10.00 MiB unpacked):
  /nix/store/v5skl3bspzhm2y13vcxcrw8w29g6phi0-file-5.45
  /nix/store/kbkh5q57h5crz1mjr2qiayq4xdi6sxhl-gnu-config-2024-01-01
  /nix/store/8dl5ryfna3hjqhvnkw7srm6wnka6agxl-gnumake-4.4.1
  /nix/store/qjjpd1310d6qi63pdmjigykcznfi3n4y-stdenv-linux
  /nix/store/y0mnc83lrdgll8bg6qll7lcbkhrr7b84-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/kbkh5q57h5crz1mjr2qiayq4xdi6sxhl-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/v5skl3bspzhm2y13vcxcrw8w29g6phi0-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/8dl5ryfna3hjqhvnkw7srm6wnka6agxl-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y0mnc83lrdgll8bg6qll7lcbkhrr7b84-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/qjjpd1310d6qi63pdmjigykcznfi3n4y-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.807027.3ff0e34b1383`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/4s5cw79sxd318a9lcch3lr45knv5fcnd-nixos-25.05/nixos`

### Notify maintainers

@aanderse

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432275
