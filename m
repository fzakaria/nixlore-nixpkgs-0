From: "harry-xm" <harry-xm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: Cannot find module 'tree-sitter-htesyypn.node'
Date: Sat, 02 Aug 2025 06:10:29 +0000
Message-ID: <430293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430293
X-GitHub-Login: harry-xm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

With opencode 0.3.110 at nixpkgs commit 00332eb9abcb4136af31daba7924730a42574de7, `/init` command reports the following error:
```
ResolveMessage: Cannot find module '/$bunfs/root/../../../tree-sitter-htesyypn.node' from '/$bunfs/root/opencode'
```
It's not a fatal error, but nonetheless should be fixed.

### Steps to reproduce

1. Start opencode 0.3.110 from nixpkgs.
2. `/init` in a folder without AGENTS.md.
3. Observe the error while AI is doing its work.

### Expected behaviour

/init command should not throw errors

### Screenshots

https://github.com/user-attachments/assets/41e981e2-71b2-44d5-a290-f66dab4a8796

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/z8d4kkif4ri434z80lbsry1wx70rhway-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430293
