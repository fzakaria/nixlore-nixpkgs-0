From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: samba
Date: Fri, 27 Feb 2026 00:40:36 +0000
Message-ID: <494532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494532
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to install samba or qemu_full on aarch64-darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322490415

### Relevant log output

```console
error: Cannot build '/nix/store/j534vvd3bhkw2a5jhz5ndlz1f5lzm6id-samba-4.22.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c44vppi7smyywqsdg2p0r7xfy6qlfbk5-samba-4.22.7-man
         /nix/store/qklyl6wchlw6q864w4cvqqkri4y4ckh3-samba-4.22.7
         /nix/store/r1nzk0rdsh7q9v7pd0sl2idfdrbxsn4m-samba-4.22.7-dev
       Last 25 log lines:
       >       |         ^~~~~~~~~~~~~~~~
       > ../../lib/ldb/tests/test_ldb_comparison_fold.c:55:27: note: expanded from macro 'STR_VAL'
       >    55 | #define STR_VAL(s, r) { { discard_const(s), sizeof(s) - 1 }, r}
       >       |                           ^~~~~~~~~~~~~~~~
       > ../../lib/replace/replace.h:790:28: note: expanded from macro 'discard_const'
       >   790 | #define discard_const(ptr) ((void *)((uintptr_t)(ptr)))
       >       |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > 72 warnings and 3 errors generated.
       >
       > [2710/3797] Linking bin/default/lib/ldb/ldb_match_test
       > clang: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
       >
       > clang: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
       >
       > clang: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
       >
       > clang: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
       >
       > clang: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
       >
       > clang: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
       >
       > Waf: Leaving directory `/nix/var/nix/builds/nix-28258-3649528351/samba-4.22.7/bin/default'
       > Build failed
       >  -> task in 'test_ldb_comparison_fold.objlist' failed with exit status 1 (run with -v to display more information)
       For full logs, run:
         nix log /nix/store/j534vvd3bhkw2a5jhz5ndlz1f5lzm6id-samba-4.22.7.drv
error: Cannot build '/nix/store/7qqz4kmadz50mdnl8ag02g62d1g527fx-qemu-10.2.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f10z3aikndwdmbrdwwg8h8mgbxsi1wm2-qemu-10.2.1-doc
         /nix/store/ij423aa2d19dxdv8ks4vh9k2lymd1bmn-qemu-10.2.1
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/v5dpdjbjkggys88dwkxb55d29bzzz0x9-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494532
