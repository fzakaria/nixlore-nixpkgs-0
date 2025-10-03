From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcache-tools: bcache enabled by default
Date: Fri, 03 Oct 2025 19:11:58 +0000
Message-ID: <448302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448302
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Currently `bcache-tools` is installed on all systems and initramfs. It shouldn't be needed in most PATHs, but it was enabled by default in the past and now people are hesitant switching it off.

This tool is used for interacting with "bcache" not "bcachefs".


https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/tasks/filesystems.nix

### Steps to reproduce

https://github.com/NixOS/nixpkgs/commit/566e32dd4290d951267e2a4d44a45c4c99f04efb

### Expected behaviour

No bcache-tools

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

NixOS 25.11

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
GitHub: https://github.com/NixOS/nixpkgs/issues/448302
