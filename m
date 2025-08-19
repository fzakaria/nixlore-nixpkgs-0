From: "223740" <223740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: gcc
Date: Tue, 19 Aug 2025 19:14:39 +0000
Message-ID: <435070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435070
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

First of all, I want to say my sincere thanks to all of you who have contributed so far.

I want to use the gcc compiler for Objective C code. the documentation says that objective c support is provided "https://search.nixos.org/packages?channel=25.05&show=gcc&query=gcc" ("The GNU Compiler Collection includes compiler front ends for C, C++, Objective-C, Fortran, OpenMP for C/C++/Fortran, and Ada, as well as libraries for these languages (libstdc++, libgomp,…).")

This is not the case, gcc cannot compile a simple Objective C program (unlike on other platforms)

### Proposed solution

```markdown
There seem to be three possible solutions:
1. remove the part from the documentation
2. add objective c support
3. make objective c support configurable, on debian you have to install an extra package called "gobjc" and "gobjc++" for gcc to provide support for Objective C
```

### Notify maintainers


@Synthetica9 
@vcunat

---


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435070
