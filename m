From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-language-server: does not include hlint plugin
Date: Sun, 29 Mar 2026 13:39:51 +0000
Message-ID: <504690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504690
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `haskell-language-server` and `haskellPackages.haskell-language-server` packages do not include the `hlint` plugin which should otherwise be turned on by default for the Haskell language server.

### Steps to reproduce

In a `haskell-language-server` shell, run `haskell-language-server-wrapper --list-plugins`

See also the respective package definitions, which do not list `hlint` as a dependency, probably the cause of this.

### Expected behaviour

`haskell-language-server` should include the `hlint` plugin

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/gd7z1pjagsg0nschgkr13b4ydz75zk3s-source`


### Notify maintainers

@maralorn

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504690
