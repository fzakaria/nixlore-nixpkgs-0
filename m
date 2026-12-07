From: "hashelq" <hashelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: Remove and change to binary build.
Date: Mon, 07 Dec 2026 16:10:50 +0000
Message-ID: <598811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598811
X-GitHub-Login: hashelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Currently the package `telegram-desktop` poses severe risks to users, because of the underlying CVE/RCEs found every single week.

Despite of that, the developers prefer introducing new CVE's inside new libraries every single week, which complicates maintaining and building the whole telegram desktop.

IG it should be better removed with a static-binary replacement they offer directly from github, or simply removed to protect users against inadequate and harmful ai-rce-slop they push.

### Steps to reproduce

Install.
Get hacked + doxxed.

### Minimal reproducer

```nix

```

### Expected behaviour

package annihilation

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

does not need here

### Notify maintainers

@NickCao 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598811
