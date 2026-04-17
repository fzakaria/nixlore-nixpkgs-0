From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude-code: sandbox lacks permissions
Date: Fri, 17 Apr 2026 15:14:51 +0000
Message-ID: <510938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510938
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After upgrading to  2.1.111 I got issues with the sandbox, maybe a packaging issue, @oskarwires? 
```
│● Bash(bash _tmp/run_tutorial_tests.sh 2>&1 | tail -3 ;)                      │
│  ⎿  Error: Exit code 126                                                     │
│     /run/current-system/sw/bin/bash: line 4:                                 │
│     /nix/store/dii6cpbdqzjcjqcy18x6n56cql0fmdg9-claude-code-2.1.111/lib/node_│
│     modules/@anthropic-ai/claude-code/vendor/seccomp/x64/apply-seccomp:      │
│     Permission denied                                                        │
│                                                                              │
│● The sandbox is failing on seccomp — not a normal rejection. The user's      │
│  /sandbox toggle shows enabled but the actual seccomp binary can't execute.  │
│  This is the sandbox bug, not policy. Let me explain to the user:            │
│                                                                              │
│  The sandbox is broken (seccomp binary permission denied) — no sandbox       │
│  commands can run. The build succeeded only when I disabled sandbox. Let me  │
│  ask how to proceed.
```

### Steps to reproduce

Enable /sandbox, let Claude use the Bash tool

### Expected behaviour

Should work as before 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

(will amend later, not available right now)

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/510938
