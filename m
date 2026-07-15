From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.envisage
Date: Wed, 15 Jul 2026 13:33:07 +0000
Message-ID: <542236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542236
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs?rev=18b9261cb3294b6d2a06d03f96872827b8fe2698#python3Packages.envisage`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337385734

### Relevant log output
```console
============================= test session starts ==============================
platform linux -- Python 3.14.6, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/envisage-7.0.4
configfile: pyproject.toml
collecting ... ^Mcollecting 50 items / 19 errors                                                ^Mcollected 50 items / 21 errors

==================================== ERRORS ====================================
________ ERROR collecting envisage/examples/tests/test_etsdemo_info.py _________
ImportError while importing test module '/build/envisage-7.0.4/envisage/examples/tests/test_etsdemo_info.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/sfbjq7mllid60l3jvxw0q2gknqldyy2l-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
envisage/examples/tests/test_etsdemo_info.py:13: in <module>
    from envisage.examples._etsdemo_info import info
envisage/examples/_etsdemo_info.py:15: in <module>
    import pkg_resources
E   ModuleNotFoundError: No module named 'pkg_resources'
```
### Additional context

Spotted while running `nixpkgs-review` against #541146

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.31, NixOS, 26.11 (Zokor), 26.11.20260702.6517942`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

### Notify maintainers

No maintainers :(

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542236
