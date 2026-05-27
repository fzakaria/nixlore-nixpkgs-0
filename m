From: "ToRRent1812" <ToRRent1812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-desktop: Broken authentication since 3.5.xx
Date: Wed, 27 May 2026 10:33:27 +0000
Message-ID: <524797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524797
X-GitHub-Login: ToRRent1812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Describe the bug

With the release of version 3.5 it is no longer possible to authenticate with github.
If You use a dev console workaround, You will be logged in, but You won't be able to push or pull due to "git "remote-https" is not a git command" error. Probably a packaging issue.

The issue wasn't present in 3.4 which 25.11 channel uses. v3.4 works out of the box, no tinkering needed.

### Steps to reproduce

Clean install github-desktop
try to login
A browser window will show but successful login won't be used by the app

### Expected behaviour

Functional authentication and basic operations

### Screenshots

https://github.com/user-attachments/assets/7996e3f3-43f3-4466-9f27-5a02861e4bf9

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12-zen1, NixOS, 26.05 (Yarara), 26.05beta1.705e9929918b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/xp5vxfv5q51y32kvm8fy7vcn9g6pjvrc-nixos-26.05/nixos`

### Notify maintainers

@dtomvan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/524797
