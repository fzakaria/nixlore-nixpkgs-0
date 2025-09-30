From: "JMarianoIFSTTAR" <JMarianoIFSTTAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dpigs: grep-status: command not found
Date: Tue, 30 Sep 2025 17:20:41 +0000
Message-ID: <447545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447545
X-GitHub-Login: JMarianoIFSTTAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Calling dpigs leads to error message
grep-status: command not found

### Steps to reproduce

1. nix-shell  -p debian-goodies
3. dpigs

### Expected behaviour

should display a list of big packages (and not fail the way it fails)

### Screenshots

https://github.com/user-attachments/assets/c22c5d3b-e86a-4f11-a0e7-c1da1e1a86c6

### Relevant log output
```console

```
### Additional context

Same problem when using the package debian-goodies after fresh install.
Need to install the package dctrl-tools

### System metadata

cf screenshot above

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447545
