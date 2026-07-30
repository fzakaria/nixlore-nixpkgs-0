From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: various fixes
Date: Thu, 30 Jul 2026 09:03:43 +0000
Message-ID: <545322.c5128761919@nixpkgs.nixlore.dev>
In-Reply-To: <545322@nixpkgs.nixlore.dev>
References: <545322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545322#issuecomment-5128761919
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545322`
Commit: `cc6f47fac11e91520e91d2c94cbdc91952bc200c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :x: 1 package failed to build:

- python313Packages.stable-baselines3

  :white_check_mark: 17 packages built:

- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.gymnasium
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.pettingzoo
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.tianshou
- python313Packages.vmas
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.scanpy
- python314Packages.scikit-bio

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :white_check_mark: 16 packages built:

- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.gymnasium
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.pettingzoo
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tianshou
- python313Packages.vmas
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.scikit-bio

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.lerobot
- python313Packages.scikit-bio
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.lerobot
- python314Packages.scikit-bio

---

python313Packages.stable-baselines3
<pre>  gym.logger.warn(
/nix/store/xnkq8kmwh0bs66lp2mzxa07w80ip9n3c-python3.13-gymnasium-1.3.0/lib/python3.13/site-packages/gymnasium/spaces/box.py:297: UserWarning: WARN: Box high&#x27;s precision lowered by casting to float32, current high.dtype=float64
  gym.logger.warn(
=============================== warnings summary ===============================
../../nix/store/9x6vxb1f26gk4lpi08ji1z8sdpb1clvc-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/9x6vxb1f26gk4lpi08ji1z8sdpb1clvc-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: env

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/9x6vxb1f26gk4lpi08ji1z8sdpb1clvc-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124
  /nix/store/9x6vxb1f26gk4lpi08ji1z8sdpb1clvc-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/test_vec_envs.py::test_vecenv_single_space, argvalues type: product
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_vec_envs.py::test_vec_deterministic[SubprocVecEnv] - ConnectionResetError: [Errno 104] Connection reset by peer
= 1 failed, 645 passed, 19 skipped, 38 deselected, 2 warnings in 83.18s (0:01:23) =</pre>
