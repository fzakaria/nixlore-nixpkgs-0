From: "aadcg" <aadcg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SBCL: Please retain the version
Date: Sat, 15 Nov 2025 09:09:38 +0000
Message-ID: <461856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461856
X-GitHub-Login: aadcg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The SBCL package recipe overrides with the version number which impacts the return value of `lisp-implementation-version`. Is there a good reason for Nix to behave in this rather unorthodox manner?

https://github.com/NixOS/nixpkgs/blob/50f126198cc4c667a968d5fcd53108b6422fd110/pkgs/development/compilers/sbcl/default.nix#L221

### Steps to reproduce

Run `sbcl --noinform --eval '(format t "~a~%" (lisp-implementation-version))' --quit` and notice that it returns `2.5.4-nixos`. 

### Expected behaviour

`sbcl --noinform --eval '(format t "~a~%" (lisp-implementation-version))' --quit` must return `2.5.4`. 



### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461856
