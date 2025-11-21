From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google Chrome: Stopped rendering CJK characters
Date: Fri, 21 Nov 2025 02:27:24 +0000
Message-ID: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Since the package was updated to version 142.0.7444.134, Chrome has stopped rendering CJK characters. It worked on version 141.0.7390.122 previously.

I tested on the latest version hitting Stable (142.0.7444.175) as well since it's newer, and the bug persists. Version 141.0.7390.122 works. This was the only change I made.

Screenshots attached.

### Steps to reproduce

Run Chrome version 142.0.7444.134 or newer and try to view https://ja.wikipedia.org/wiki/%E3%83%A1%E3%82%A4%E3%83%B3%E3%83%9A%E3%83%BC%E3%82%B8

### Expected behaviour

CJK characters will render properly, instead of whitespace.

### Screenshots

Version 142.0.7444.175 fails to render
https://github.com/user-attachments/assets/3f57edd0-7a5d-413d-a1d1-a6f498ddaeae

Version 141.0.7390.122 renders successfully
https://github.com/user-attachments/assets/6076e535-c4ad-4e00-b985-418bdf512f74

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`

### Notify maintainers

@JohnRTitor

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463615
