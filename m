From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: racket(-minimal): libedit.so.3 missing
Date: Sat, 22 Nov 2025 17:40:06 +0000
Message-ID: <464051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464051
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug
```
Welcome to Racket v8.18 [cs].
; Warning: no readline support (ffi-lib: could not load foreign library
path: libedit.so.3
system error: libedit.so.3: cannot open shared object file: No such file or directory)
```
This is the error that I am getting, when I call `racket` on home-manager (Garuda)

I can use the repl itself, but there is no readline support (whatever that means, I just wanted to report the error, maybe its meaningless?)

### Steps to reproduce

1. Install racket-minimal
2. run `racket` in command line.

### Expected behaviour

No error message

### Screenshots

https://github.com/user-attachments/assets/d021bdd8-293e-4f0c-881f-0cfc64bfc0c4

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

I am using home manager

### Notify maintainers

@rc-zb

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464051
