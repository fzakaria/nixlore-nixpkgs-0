From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: unityhub-fhs-env causes font rendering issues
Date: Wed, 27 Aug 2025 08:55:19 +0000
Message-ID: <437455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437455
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The Unity editor (run through the unityhub-fhs-env) is lacking fonts in some places

This also affects ALCOM when run through the unityhub-fhs-env

See screenshots section

### Steps to reproduce

Run the Unity editor through the unityhub-fhs-env

### Expected behaviour

Fonts should render correctly

### Screenshots

https://github.com/user-attachments/assets/ade330e3-8c13-4bec-b9eb-b237afbca074

https://github.com/user-attachments/assets/56dcb470-8002-4d9e-971a-90e36edcb2a5

### Relevant log output
```console

```
### Additional context

This is a regression, from this commit I believe https://github.com/NixOS/nixpkgs/commit/c278dfd3e770e97bc5448be9dd253cff9c3455cf

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1-zen1, NixOS, 25.11 (Xantusia), 25.11.20250827.305f6ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/31wx3a12wzckkr3cm3x68lwf9jsa4m0a-source`

### Notify maintainers

@huantianad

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437455
