From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sbcl 2.4.6
Date: Wed, 22 Jul 2026 22:11:09 +0000
Message-ID: <544703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544703
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

https://hydra.nixos.org/build/338616849
https://hydra.nixos.org/build/338964326

The build gets stuck on hydra. Please take a look.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/338616849

### Relevant log output

```console
; in: DEFUN FOO
;     (TYPE VECTOR BAZ)
; 
; caught WARNING:
;   undefined variable: COMMON-LISP-USER::BAZ
; 
; compilation unit finished
;   Undefined variable:
;     BAZ
;   caught 1 WARNING condition

; wrote /build/compiler-test-75152/compiler-test.fasl
; compilation finished in 0:00:00.001
test fail-compile ok
; compiling file "/build/compiler-test-75152/compiler-test.lisp" (written 18 JUL 2026 12:23:45 AM):

; file: /build/compiler-test-75152/compiler-test.lisp
; in: DEFUN FOO
;     (DYNAMIC-EXTENT VEC)
; 
; caught WARNING:
;   undefined variable: COMMON-LISP-USER::VEC
; 
; compilation unit finished
;   Undefined variable:
;     VEC
;   caught 1 WARNING condition

; wrote /build/compiler-test-75152/compiler-test.fasl
; compilation finished in 0:00:00.002
test fail-compile ok
; compiling file "/build/compiler-test-75152/compiler-test.lisp" (written 18 JUL 2026 12:23:45 AM):

; file: /build/compiler-test-75152/compiler-test.lisp
; in: SETQ NONEXISTENT
;     (SETQ NONEXISTENT T)
; 
; caught WARNING:
;   undefined variable: COMMON-LISP-USER::NONEXISTENT
; 
; compilation unit finished
;   Undefined variable:
;     NONEXISTENT
;   caught 1 WARNING condition

; wrote /build/compiler-test-75152/compiler-test.fasl
; compilation finished in 0:00:00.000
test fail-compile ok
// Running elf-sans-immobile.test.sh in COMPILE evaluator mode
```

### Additional context

Always stuck at

> // Running elf-sans-immobile.test.sh in COMPILE evaluator mode

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260713.7425895`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7+1`
 - nixpkgs: `/nix/store/yjycfafa37rh1sbl2qna4viajxlqzywl-source`

### Notify maintainers

@7c6f434c @Uthar @hraban @lukego @nagy 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544703
