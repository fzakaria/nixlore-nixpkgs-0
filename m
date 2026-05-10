From: "naotoo1" <naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.prosemble: init at 2.0.0
Date: Sun, 10 May 2026 21:54:45 +0000
Message-ID: <518865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518865
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [prosemble](https://github.com/naotoo1/prosemble) — a JAX-based library for research and application of prototype-based machine learning methods and other interpretable models with GPU acceleration. The focus of Prosemble is ease-of-use, extensibility and speed.

- 71 models: supervised classification, one-class novelty detection, unsupervised clustering, topological learning
- Pure functional JAX with JIT compilation, lax.scan training loops, mixed precision, mini-batch support
- Published on PyPI: https://pypi.org/project/prosemble/2.0.0/

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested via one or more of the following methods
  - [x] Built by `nix-build` (1144 tests passing, 7 skipped)
  - [x] Package tests at `passthru.tests` (pytestCheckHook with full test suite)
  - [x] Tested basic functionality of all binary files — N/A (library, no binaries)
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review`
  - No reverse dependencies (new package)
- [x] Ensured that relevant documentation is up to date
- [x] Fits CONTRIBUTING.md
- [x] Added myself to maintainer list

## Notes for reviewers

- Uses `fetchPypi` as source
- Pure Python package — works on all platforms (confirmed by CI eval on all four)
- JAX/jaxlib listed as optional dependencies (CPU-only sufficient for tests)
- One test file disabled (`test_riemannian_neural_gas.py`) due to missing `geomstats` dependency not yet in nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518865
base-commit: b08f1c0dfca0f63bac7d2c507d74ed92d02adc42
