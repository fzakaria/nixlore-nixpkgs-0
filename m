From: "1RandHomme" <1RandHomme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evolution: Backup failed because of tar dependancy
Date: Wed, 26 Nov 2025 22:03:26 +0000
Message-ID: <465392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465392
X-GitHub-Login: 1RandHomme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When I'm trying to load a backup I've got an error message saying "tar" program is not found.

### Steps to reproduce

1. Add evolution to configuration.nix with stable repo : `pkgs.evolution`
2. Update & reboot
3. Open evelution
4. Click on "Next" in the welcome tutorial
5. Check the box for loading a previous backup
6. Select a backup at tar.gz format from evolution

### Expected behaviour

Using backup functionnality.

### Screenshots

https://github.com/user-attachments/assets/016fa902-a3b7-4301-b537-813f19905073

### Relevant log output
```console

```
### Additional context

Some Discord user say to me it's a problem of dependency to tar package and advised me to report the issue. I've searched in issues before but found nothing about tar dependency problem.

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/lfwfj17y9fpjb73nsj2m35rmkh587a0x-stdenv-linux
copying path '/nix/store/lfwfj17y9fpjb73nsj2m35rmkh587a0x-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, GLF-OS, 25.05 (Warbler), 25.05.20251124.1c8ba8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/79nihxkkd2gix5y4ijf0zmyznx04lghn-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465392
