From: "alexandrucaraus" <alexandrucaraus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anydesk: version 8.0.2 fails to install, and not listed in downloads on the provider website
Date: Tue, 30 Jun 2026 22:09:13 +0000
Message-ID: <537193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537193
X-GitHub-Login: alexandrucaraus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Build my system = 26.05 with anydesk, and it fails on the download step.
The nixpkgs list verion 8.0.2 is used, however this version is not listed in the downloads options of the website

https://github.com/user-attachments/assets/91fb29d0-225a-4ce2-bbe5-11f58a1cf488

### Steps to reproduce

do a nixos-switch rebuild for 26.05

### Expected behaviour

to rebuild

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOS, 26.05 (Yarara), 26.05.20260629.1f01958`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/yzpbrhbmaxbrpvn1wfx06zbm1chykk8b-source`

### Notify maintainers

@FraioVeio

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
GitHub: https://github.com/NixOS/nixpkgs/issues/537193
