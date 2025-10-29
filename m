From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go_1_25: v1.25.3 on 25.05 but v1.25.2 on master
Date: Wed, 29 Oct 2025 15:49:53 +0000
Message-ID: <456759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456759
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

[nixpkgs 25.05.](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/development/compilers/go/1.25.nix#L31) contains go_1_25 on version 1.25.3 but [nixpkgs master](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/1.25.nix#L31) and [nixpkgs unstable](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/go/1.25.nix#L31) go_latest is only 1.25.2 (go 1_25 doesn't even appear anywhere)

AFAAIU this should be reversed normally. Currently the 25.05 branch is ahead of master.

### Steps to reproduce

see description

### Expected behaviour

unstable to be ahead of all releases

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

all systems

### Notify maintainers

@NixOS/golang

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456759
