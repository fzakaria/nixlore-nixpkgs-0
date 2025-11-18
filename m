From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: distrobox: missing binaries
Date: Tue, 18 Nov 2025 17:27:41 +0000
Message-ID: <462947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462947
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running `distrobox create -i <image>` results in
```
/run/current-system/sw/bin/distrobox-create: line 725: grep: command not found
/run/current-system/sw/bin/distrobox-create: line 927: grep: command not found
```
Same goes for the other distrobox scripts:
```
/run/current-system/sw/bin/distrobox-enter: line 441: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 441: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 441: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 461: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 461: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 461: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 461: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 461: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 461: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 488: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 488: grep: command not found
/run/current-system/sw/bin/distrobox-enter: line 512: grep: command not found
```
### Steps to reproduce

-

### Expected behaviour

-

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

x86_64-linux

### Notify maintainers

@AtilaSaraiva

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462947
