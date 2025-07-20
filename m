From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hivex: shebang of hivexget not correctly replaced
Date: Sun, 20 Jul 2025 12:16:55 +0000
Message-ID: <426907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426907
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The executable `hivexget` has the wrong shebang. In the current release, the first line is realized to `#!/bin/bash -`, which is not working.

### Steps to reproduce

1. run `nix shell nixpkgs#hivex`
2. run `hivexget`

This issues the following error message if executed within bash:
```
bash: /nix/store/v2614mj4pam4xjlnj4x3cmjjfl7fwc60-hivex-1.3.24/bin/hivexget: cannot execute: required file not found
```

Within zsh:
```
zsh: /nix/store/v2614mj4pam4xjlnj4x3cmjjfl7fwc60-hivex-1.3.24/bin/hivexget: bad interpreter: /bin/bash: no such file or directory
```

### Expected behaviour

The executable should be able to run & should a show e.g. a help message.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05.20250531.a59eb78`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/53pzmaza73pl8q2yl1q62h7ncx21nxc1-source`

### Notify maintainers

@offlinehacker 
(sorry for the other person I tagged by accident, the github tag & the Nix maintainer name of the real maintainer differ)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426907
