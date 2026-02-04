From: "NeuerUser" <NeuerUser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fprintd: package is 3 years old, please update to current stable 1.94.9
Date: Wed, 04 Feb 2026 15:41:34 +0000
Message-ID: <486951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486951
X-GitHub-Login: NeuerUser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The package in nixpkgs uses version 1.94.5, which was published in 2022. Since then many new devices have been added. i an therefore compiling the current 1.94.9 version myself. It would be great, if the stable and unstable channel could be updated to version 1.94.9.

### Steps to reproduce

Check search.nixos.org for fprintd, see current version is 1.94.5.

### Expected behaviour

package should be updated to 1.94.9 (SHA: sha256-aGIz50S0zfE3rV6QJp8iQz3uUVn8WAL68KU70j8GyOU=)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 25.11 (Xantusia), 25.11.20260202.d04d854`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/k8p0bj6s5j60i40crrg6nax8lgf76kl6-source`


### Notify maintainers

There are no maintainers. That is probably the problem. On the other hand, there is only a very simple patch needed:

  ```
version = "1.94.9";
hash = "sha256-aGIz50S0zfE3rV6QJp8iQz3uUVn8WAL68KU70j8GyOU=";
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/486951
