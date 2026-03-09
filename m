From: "kirasok" <kirasok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash-language-server: doesn't provide formatting
Date: Mon, 09 Mar 2026 10:35:11 +0000
Message-ID: <498184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498184
X-GitHub-Login: kirasok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Per [bash-language-server README#Dependencies](https://github.com/bash-lsp/bash-language-server/blob/main/README.md#dependencies), it only provides formatting if shfmt is available in $PATH.

Currently, [package](https://github.com/NixOS/nixpkgs/blob/aca4d95fce4914b3892661bcb80b8087293536c6/pkgs/by-name/ba/bash-language-server/package.nix#L73) doesn't provide it

### Steps to reproduce

1. Install bash-language-server
2. Ensure shfmt is not available in $PATH
3. Formatting is not working

### Expected behaviour

Formatting should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`
 ```

### Notify maintainers

- @doronbehar 
- @gepbird 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/498184
