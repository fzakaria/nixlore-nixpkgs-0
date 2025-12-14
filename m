From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: missing cursor-shape-v1 support
Date: Sun, 14 Dec 2025 11:17:13 +0000
Message-ID: <470695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470695
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

https://github.com/elementary/gala/issues/2683

We pin mutter to 46 on Pantheon. mutter 46 does not support `cursor-shape-v1`. This causes large ugly fallback cursor when running GTK4 apps.

We need to update Pantheon's mutter to 48 or later.

I did a quick attempt in https://github.com/NixOS/nixpkgs/compare/master...bobby285271:nixpkgs:wip-pantheon-mutter48 but then the greeter crashes on startup and I haven't looked into it yet (ugh, Arch Linux also pins mutter [to 46](https://archlinux.org/packages/extra/x86_64/mutter46/) so we don't know if any distros have got this working yet)

### Steps to reproduce

1. Use some GTK4 apps.

### Expected behaviour

A good looking cursor...

### Screenshots

Bad:

https://github.com/user-attachments/assets/3bb944b6-3701-4b73-b5e8-1f8244cd18ae

Good:

https://github.com/user-attachments/assets/c78d2b04-7015-43a8-b950-274e8acd88d5

### System metadata

Nixpkgs https://github.com/bobby285271/nixpkgs/commit/5eea3ffe3c752b21d59f67f265754478a893586f

### Notify maintainers

@NixOS/pantheon  (and also cc @amz-x)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470695
