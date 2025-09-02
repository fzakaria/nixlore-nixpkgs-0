From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-runner: SQLite3 required
Date: Tue, 02 Sep 2025 17:51:33 +0000
Message-ID: <439662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439662
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hi, when the vscode-runner package is installed the system will from time to time show a System Notifications popup informing about a "VS Code Runner: SQLite 3 Error" stating that it requires the sqlite3 package to read the VSCode database file. This appears to be caused by some background task, as it is not related to any direct user action and just pops up by its own when. Even when the computer is just left idle for a few hours.

### Steps to reproduce

1. Install the vscode-runner package
2. Wait for multiple hours while logged in on the desktop (or do things, but waiting is enough, just ensure the system doesn't go into standby or lock the screen though).

### Expected behaviour

No error popup

### Screenshots

https://github.com/user-attachments/assets/7587d35d-9aa4-4a22-96fe-7649a6da964e

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux
copying path '/nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.05 (Warbler), 25.05.809186.b4c2c57c31e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/3pim0wx1six4f644pznfa2wjbmygwfxi-nixos-25.05/nixos`

### Notify maintainers

@pinage404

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439662
