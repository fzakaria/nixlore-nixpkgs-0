From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_zen: Kernel panic
Date: Thu, 12 Nov 2026 21:39:42 +0000
Message-ID: <587387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587387
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I get a kernel panic after updating my system

### Steps to reproduce

- switch to `linux_zen` as kernel package
- update flake
- rebuild system

### Minimal reproducer
```nix

```
### Expected behaviour

The system should boot

### Screenshots

https://github.com/user-attachments/assets/850bfbcb-1262-4ad2-9974-fb3d2398941f

### Relevant log output
```console

```
### Additional context

No logs there, crashes before logging face.

### System metadata

# I reproduce it as far as I can, as it crashes before the possibility:
- system: `x86_64-linux`
- host os: `Linux 7.3.4-zen1, NixOS 26.11 (Zokor)`
- sandbox: `yes`

### Notify maintainers

@thiagokokada @jerrysm64 @AxerTheAxe @eljamm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587387
