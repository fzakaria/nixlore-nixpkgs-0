From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: checkov: Package "checkov-3.2.471" does not have the meta.mainProgram attribute.
Date: Tue, 23 Sep 2025 12:57:33 +0000
Message-ID: <445534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445534
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Using `lib.meta.getExe` on `checkov` package displays this error:

> Package "checkov-3.2.471" does not have the meta.mainProgram attribute.

### Steps to reproduce



```nix
{ lib, pkgs, ... }
let
  inherit (pkgs) checkov;
  command = lib.meta.getExe checkov;
in {;
}
```


### Expected behaviour

checkov package has the `meta.mainProgram` attribute.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-44-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs-24.11"`
 - nixpkgs: `/nix/store/cxnby6i7gvjv7kd82rsi345kibz2ri2f-nixpkgs/nixpkgs`

### Notify maintainers

@anhdle14 @fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445534
