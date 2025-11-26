From: "Doridian" <Doridian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mktxp: pyyaml not included in denpendency list
Date: Wed, 26 Nov 2025 16:48:07 +0000
Message-ID: <465301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465301
X-GitHub-Login: Doridian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

mktxp now depends on pyyaml: https://github.com/akpw/mktxp/blob/main/setup.py#L54

This dependency got introduced in 1.2.11 according to GitHub: https://github.com/akpw/mktxp/commit/a7c1a14371de971e61355f063e3f81f4856b6eb3

However, the package here does not seem to reflect this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mk/mktxp/package.nix#L26-L35

### Steps to reproduce

Try to build and run `mktxp`.

Get error `ModuleNotFoundError: No module named 'yaml'`

### Expected behaviour

The program to function correctly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

To ensure this is the issue, I have locally overridden the package and now it functions correctly: https://github.com/FoxDenHome/core/blob/main/nix/modules/nixos/services/monitoring/mktxp/main.nix#L12-L21

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11.20251124.a320ce8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mj8s60rh7ramcjvq2ipaks1wxsmzkxh6-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465301
