From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.optuna
Date: Tue, 28 Jul 2026 02:00:18 +0000
Message-ID: <546518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546518
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A python3Packages.optuna

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/338600357

### Relevant log output
```console
=========================== short test summary info ============================
FAILED tests/visualization_tests/test_utils.py::test_filter_inf_trials_message[True] - assert 2 == 1
FAILED tests/test_logging.py::test_default_handler - assert not [<_LiveLoggingNullHandler (NOTSET)>, <_FileHandler /dev/null (NO...
FAILED tests/test_logging.py::test_propagation - AssertionError: assert 'no-propagation' not in 'INFO     op...ropagation\n'
==== 3 failed, 5064 passed, 129 skipped, 472 warnings in 506.45s (0:08:26) =====
```
### Additional context

_No response_

### System metadata

Hydra

### Notify maintainers

@natsukium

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546518
