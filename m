From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyperspeedcube: wrong license
Date: Tue, 09 Dec 2025 12:32:56 +0000
Message-ID: <469274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469274
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hyperspeedcube 1.0.12 is licensed the MIT or Apache 2.0, but the derivation in nixpkgs lists an unfree license instead.

### Steps to reproduce

Try to evaluate `hyperspeedcube` with `NIXPKGS_ALLOW_UNFREE=0`.

### Expected behaviour

It should evaluate.

### Screenshots

https://github.com/user-attachments/assets/96f970d7-6648-43c5-bf4a-90317e8cde9c

https://github.com/user-attachments/assets/13e003a6-f80e-4906-b252-b79ebf15558f

https://github.com/user-attachments/assets/47fe6492-76bc-4c35-a57e-71d6f92731d4

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251201.6c8f0cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(noiioiu): `""`
 - channels(root): `"nixos-25.11, unstable"`
 - nixpkgs: `/nix/store/162kha048mrb46071baq9xb2jsr61wy9-source`

### Notify maintainers

@OmnipotentEntity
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
GitHub: https://github.com/NixOS/nixpkgs/issues/469274
