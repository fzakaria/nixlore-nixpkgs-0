From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude: claude --worktree --tmux does not work
Date: Mon, 23 Feb 2026 01:59:02 +0000
Message-ID: <493194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493194
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug
```
claude --worktree --tmux
```
Opens Tmux but to a NodeJS REPL.

https://github.com/user-attachments/assets/6ff23db0-9e09-43ec-b091-a2a48b9564ff

### Steps to reproduce
```
❯ claude --version
2.1.50 (Claude Code)
❯ claude --worktree --tmux
Created worktree: /home/wnasreddine/code/repositories/github.com/kalbasit/ncps/.claude/worktrees/bright-fox-ho4m (based on origin/main)
[exited]
^C
```
### Expected behaviour

Claude opens a new Tmux session

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/md7rfsw93i5pfylwn11fgg3fpva88ahl-b78ghphnmfhlci5jhzvng2mgbk3ysrwa-nixpkgs-patched-ea156c6`
```
### Notify maintainers

@adeci @malo @markus1189 @omarjatoi @xiaoxiangmoe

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493194
