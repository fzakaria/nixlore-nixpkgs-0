From: "nihaals" <nihaals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude-code: npm build with Node is used over native
Date: Mon, 12 Jan 2026 13:22:13 +0000
Message-ID: <479344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479344
X-GitHub-Login: nihaals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

This is more of a request than a bug but this template seemed to fit more than the outdated one (sorry if there is a more correct place to file something like this, I haven't made an issue like this for a package before).

Claude Code has some native-specific and Bun-specific features. For example, on first set up, "Syntax highlighting available only in native build" is shown. There are also changes mentioned in the changelog that focus on not-npm, for example:
https://github.com/anthropics/claude-code/blob/0359f24538eae61e0ef6ac6220e8a861811fe1bb/CHANGELOG.md?plain=1#L132

Maybe moving to Anthropic's Bun binary build ("native") is better long-term than using npm and Node?

The URL format for the binary and how to check for updates are already mentioned in the [Homebrew Cask](https://github.com/Homebrew/homebrew-cask/blob/be77ff7ca12f72c361627941ff9447704cf83520/Casks/c/claude-code.rb).

### Steps to reproduce

1. Delete/move `~/.claude.json` and `~/.claude/`
2. Run `claude`
3. Notice "Syntax highlighting available only in native build"

### Expected behaviour

Syntax highlighting works

### Screenshots

https://github.com/user-attachments/assets/dc59fcb3-244a-4995-b740-e264c0879c17

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.64, NixOS, 25.11 (Xantusia), 25.11.20260110.d030887`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/6jpqizx7l0z36vsz4zvmqyafbd77w0g8-source`

### Notify maintainers

@malob @markus1189 @omarjatoi @xiaoxiangmoe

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479344
