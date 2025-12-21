From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue decrypting disk after installation
Date: Sun, 21 Dec 2025 15:19:32 +0000
Message-ID: <472976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472976
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hello.
I have just installed NixOS using the live ISO (selected Gnome LTS). The installation was ok but when I booted after installation the passphrase to decrypt the disk drive wasn't recognised.  I booted the live ISO and decrypted the disk drive successfully using the same passphrase. So it seems to be a bug during installation.

### Steps to reproduce

- download the live ISO file for amd64/intel
- select Gnome during installation
- encrypt disk drive during installation
- boot after installation and try to decrypt using the same passphrase set during installation

### Expected behaviour

the passphrase should have been recognised when booting after the installation.

### Screenshots

https://github.com/user-attachments/assets/7a4f17bb-4400-4da9-978f-3626ee3f37f0

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

not available

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472976
