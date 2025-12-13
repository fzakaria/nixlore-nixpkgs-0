From: "mketab" <mketab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.plasma-vault: Unable to create vault.
Date: Sat, 13 Dec 2025 03:21:49 +0000
Message-ID: <470340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470340
X-GitHub-Login: mketab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When attempting to create a new KDE vault, the option to click next is grayed out no matter what you try to name the vault. Ordinary strings do not work, nor do paths. There are no configuration options. I installed gocryptfs separately from the one that its packaged with and rebooted to see if maybe there was a problem with backends. That did not fix the issue.

### Steps to reproduce

1. Install kdePackages.plasma-vault
2. Log out of desktop session or reboot
3. Attempt to create a vault through Show Hidden Icons -> Vaults -> Create New Vault

### Expected behaviour

Being able to create a vault.

### Screenshots

https://github.com/user-attachments/assets/647f7a2f-a5af-48ba-a898-bcf607a0b974

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.11 (Xantusia), 25.11.941.c97c47f2bac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/p3znwywazg134amv3if13prh512ncz0b-nixos-25.11/nixos`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SCOTT-HAMILTON @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470340
