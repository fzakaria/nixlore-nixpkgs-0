From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hatch
Date: Sat, 15 Nov 2025 13:02:28 +0000
Message-ID: <461912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461912
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-shell -p hatch`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313358369

### Relevant log output

```console
/build/source/tests/cli/build/test_build.py:763: AssertionError
=========================== short test summary info ============================
FAILED tests/cli/build/test_build.py::test_plugin_dependencies_unmet - AssertionError: assert 'Syncing envi...one-any.whl\n' == 'Syncing envi...on...
FAILED tests/cli/build/test_build.py::test_explicit_directory - AssertionError: assert '────────────...one-any.whl\n' == '────────────...on...
FAILED tests/cli/build/test_build.py::test_explicit_directory_env_var - AssertionError: assert '────────────...one-any.whl\n' == '────────────...on...
FAILED tests/cli/build/test_build.py::test_clean - AssertionError: assert '────────────...one-any.whl\n' == '────────────...on...
FAILED tests/cli/self/test_self.py::test - AssertionError: Usage: hatch ac57ca16 [OPTIONS] COMMAND [ARGS]...
FAILED tests/cli/build/test_build.py::test_clean_env_var - AssertionError: assert '────────────...one-any.whl\n' == '────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_hooks_after - AssertionError: assert '────────────...one-any.whl\n' == '────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_hooks_after_env_var - AssertionError: assert '────────────...one-any.whl\n' == '────────────...on...
================= 8 failed, 1471 passed, 116 skipped in 18.56s =================
error: Cannot build '/nix/store/i61kv59z28wkhjgkmq3bz58kgqhx8p19-hatch-1.14.2.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`

### Notify maintainers

@onny 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461912
