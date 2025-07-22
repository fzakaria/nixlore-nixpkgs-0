From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio: Cannot access home
Date: Tue, 22 Jul 2025 05:11:33 +0000
Message-ID: <427328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427328
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Upon trying to use `android-studio` it is unable to access any subdirectory within home.

### Steps to reproduce

1. Install `android-studio`
2. Install the android-sdk (and observe that that works)
3. Try to open/create any project within `/home/${USER}`
4. Observe that any user under `/home` is inaccessible (does not appear)

### Expected behaviour

Files under $HOME are accessible.

### Screenshots

https://github.com/user-attachments/assets/348975ce-7d30-4811-888b-6d7cb7f417e8

### Relevant log output
```console

```
### Additional context

When looking at the screen shot, you might see that there is a directory there called `big-data`. This is a different drive from the actual drive, and this is accessible along with all its subdirectories, but bind-mounts and symlinks to the home directory are still inaccessible.

I attempted this on two different machines, and this error persists.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`

### Notify maintainers

@alapshin @adrian-gierakowski @hadilq @johnrtitor @numinit @RossComputerGuy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427328
