From: "ToRRent1812" <ToRRent1812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf: WebGL missing on latest release
Date: Thu, 26 Mar 2026 23:25:55 +0000
Message-ID: <503889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503889
X-GitHub-Login: ToRRent1812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After browser update, currently at 148.0.2-3, the browser is missing webgl support, even when it's enabled. Wasn't an issue in 148.0.1

### Steps to reproduce

Update nixos-unstable
run librewolf

### Expected behaviour

functional webgl

### Screenshots

https://github.com/user-attachments/assets/51207b4c-1007-4416-8a9b-c702ae431ca9

https://github.com/user-attachments/assets/9e095361-8338-4193-b35a-5d29b4524734

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 26.05 (Yarara), 26.05pre969196.46db2e09e1d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ha66nqxl4sx8smvp63hrq6gwjiwvlzwl-nixos/nixos`

### Notify maintainers

@DominicWrege @fpletz @Hythera

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503889
