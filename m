From: "alexeyabel" <alexeyabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: stops decrypting local volumes after only 2 tries
Date: Mon, 22 Jun 2026 19:49:31 +0000
Message-ID: <534360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534360
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

If I enter my decryption passphrase incorrectly 2 times "Cryptography Setup for root" fails during system startup. This is an infuriatingly low number, since long passphrases are hard to type correctly and this forces me to reboot the entire computer again. Please increase this to at least 10 tries or change to (probably?) unlimited as it was in 25.11.

### Steps to reproduce

Bootup NixOS computer. Type your passphrase wrong twice.

### Expected behaviour

I am prompted to type in the passphrase again until I enter it correctly.

### Screenshots

https://github.com/user-attachments/assets/0ca8082e-97cc-4496-b578-4897610017ef

### Relevant log output
```console

```
### Additional context

This was one of main things that I hated about Ubuntu (3 tries there). Don't make me hate NixOS.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.1550.bd0ff2d3eac2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"agenix, home-manager-26.05.tar.gz, nixos-26.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/kkvnxw144nh66406jq7i6a9gdp2bkz2m-nixos-26.05/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534360
