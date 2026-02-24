From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.plotly
Date: Tue, 24 Feb 2026 09:20:57 +0000
Message-ID: <493605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493605
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Build the package against `master`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322424088

### Relevant log output

```console
==================================== ERRORS ====================================
___________________________ ERROR collecting plotly ____________________________
/nix/store/qm4cngcbz2dx863cjabdfhibg93p9hw0-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py:168: in register
    self._verify_hook(hook, hookimpl)
/nix/store/qm4cngcbz2dx863cjabdfhibg93p9hw0-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py:355: in _verify_hook
    _warn_for_function(argname_warning, hookimpl.function)
/nix/store/qm4cngcbz2dx863cjabdfhibg93p9hw0-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py:41: in _warn_for_function
    warnings.warn_explicit(
E   pytest.PytestRemovedIn9Warning: The (path: py.path.local) argument is deprecated, please use (collection_path: pathlib.Path)
E   see https://docs.pytest.org/en/latest/deprecations.html#py-path-local-arguments-for-hooks-replaced-with-pathlib-path
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.16.0) 2.33.3`
 - nixpkgs: `/nix/store/00k5v1i44s1dqjryvq6q414rnha8x6ld-source`

### Notify maintainers

@Pandapip1 @sarahec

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493605
