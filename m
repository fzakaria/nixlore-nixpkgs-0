From: "Doridian" <Doridian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.albumentations: Does not build (with CUDA support)
Date: Sat, 18 Jul 2026 16:05:24 +0000
Message-ID: <543263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543263
X-GitHub-Login: Doridian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The python albumentations package currently fails to build. Precisely, it fails on one of the tests

### Steps to reproduce

- Try building the package (or, in my case, immich, with CUDA enabled)
- albumentations package fails with error

### Expected behaviour

The package compiles

### Screenshots

_No response_

### Relevant log output

```console
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_blur.py::test_gaussian_blur_matches_pil - ValueError: The truth value of an array with more than one element is ambiguous. Use a.any()>
= 1 failed, 8813 passed, 41 skipped, 118 deselected, 1096 warnings in 93.75s (0:01:33) =
```

### Additional context

I have disabled the test for now in my local nixpkgs, and it seems to work.

Not sure if this is a broken test or an indicator of a problem.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.05 (Yarara), 26.05.20260714.8eeec93`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/w7jlm6h1q7x5x108zd17b9g5y157c72q-source`


### Notify maintainers

@natsukium

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543263
