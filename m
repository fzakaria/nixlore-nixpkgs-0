From: "enpassant" <enpassant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roc: cannot build
Date: Sun, 14 Dec 2025 19:22:39 +0000
Message-ID: <470823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470823
X-GitHub-Login: enpassant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

roc fails to build with errors specified below

### Steps to reproduce

Use nixpkgs revision "7fd1d9ad6bfe2f52544a5be4d9e09bc8c7eae226"
    or unstable revision "2fbfb1d73d239d2402a8fe03963e37aab15abe8b"
Add roc to packages
Rebuild NixOS


### Expected behaviour

roc to build and install correctly

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/xxy844bqi0hklz205qkkibxqb3svsfs0-roc-0-alpha4.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/0hcf6q3xv6w65yy2ywfdk3drv12cmij2-roc-0-alpha4
       Last 25 log lines:
       >     test_snapshots::type_tuple_where_annotation
       >     test_snapshots::underscore_expr_in_def
       >     test_snapshots::underscore_in_assignment_pattern
       >     test_snapshots::value_def_confusion
       >     test_snapshots::when_in_assignment
       >     test_snapshots::when_in_binop_in_assign_with_sneaky_newline
       >     test_snapshots::when_in_function
       >     test_snapshots::when_in_function_python_style_indent
       >     test_snapshots::where_and_implements_lookalikes
       >     test_snapshots::where_clause_function
       >     test_snapshots::where_clause_multiple_bound_abilities
       >     test_snapshots::where_clause_multiple_has
       >     test_snapshots::where_clause_multiple_has_across_newlines
       >     test_snapshots::where_clause_non_function
       >     test_snapshots::where_clause_on_newline
       >     test_snapshots::where_ident
       >     test_snapshots::where_implements_lots_of_newlines
       >     test_snapshots::where_in_parens
       >     test_snapshots::where_in_tuple_after_comment
       >     test_snapshots::where_in_tuple_plain
       >     test_snapshots::where_newline_p_implements
       >
       > test result: FAILED. 376 passed; 270 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s
       >
       > error: test failed, to rerun pass `-p test_syntax --test test_snapshots`
       For full logs, run:
         nix log /nix/store/xxy844bqi0hklz205qkkibxqb3svsfs0-roc-0-alpha4.drv
error: Cannot build '/nix/store/nxwr3y46crv54lkd1l3dch2rvxqc2s36-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rj1arl1jb1942yd5nm25aqx7v0blhspl-home-manager-path
error: Cannot build '/nix/store/qwb4dqyk8khvwsww7dsy7zrf5bxm30ms-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y856k6k6ppih83m9z2xykf7l0yq8ir9z-home-manager-generation
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.11 (Xantusia), 25.11.20251214.7fd1d9a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/zamskn8kdw6vvmfi28rgxa3jvp3r22cf-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/470823
