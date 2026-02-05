From: "behrangsa" <behrangsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ytdl-sub-2025.11.18: Tries to run integration tests (unsafe, and non deterministic)
Date: Thu, 05 Feb 2026 11:48:26 +0000
Message-ID: <487210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487210
X-GitHub-Login: behrangsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Adding `ytdl-sub-2025.11.18` to `configuration.nix` leads to:

```
Successfully managed to find version 2025.11.18 in the output of the command /nix/store/w277ly2xvsiw3l2vi64vw2xy9sgkl67g-ytdl-sub-2025.11.18/bin/ytdl-sub --version
ytdl-sub 2025.11.18
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/e2e -k not\ \(test_logger_can_be_cleaned_during_execution\)\ and\ not\ \(test_presets_run\)\ and\ not\ \(test_thumbnail\)
============================= test session starts ==============================
platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 977 items / 23 deselected / 954 selected

tests/integration/cli/test_dl.py ....                                    [  0%]
```

Running the integration tests is both _potentially_ unsafe, and non-deterministic (internet issues, firewall issues, etc.)



### Steps to reproduce

1. Add ytdl-sub to configuration.nix
2. Rebuild/switch

### Expected behaviour

Skip integration tests

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 25.11 (Xantusia), 25.11.5198.e576e3c9cf9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/w5j7dql1w9jwylkvl5fji8pphc0rgidl-nixos-25.11/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487210
