From: "retblast" <retblast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opentype-feature-freezer: name 'fontTools' is not defined
Date: Sat, 15 Nov 2025 19:15:06 +0000
Message-ID: <462016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462016
X-GitHub-Login: retblast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixos-unstable 

### Describe the bug

Trying to use the cli tool, doesn't work, gives that error

### Steps to reproduce

1. Install (in config or nix shell) the package
2. Try to use the program, even using `pyftfeatfreeze -f 'ss03,ss04,ss05,cv02,cv06,cv10' -S -U retblast -R 'CommitMonoV143/CommitMono' CommitMono-400-Regular.ttf test.ttf` doesn't work


### Expected behaviour

The program just works. I thought maybe it broke, I asked a friend to test it on their macbook, worked fine.

### Screenshots

_No response_

### Relevant log output

```console
WARNING: [_openFontTTX] TTX cannot open CommitMono-400-Regular.ttf: name 'fontTools' is not defined
ERROR: Failed to open font. Aborting.
WARNING: Errors during processing.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20251111.9da7f1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source`


### Notify maintainers

@jopejoe1 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462016
