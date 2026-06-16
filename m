From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: fix __structuredAttrs typo
Date: Tue, 16 Jun 2026 22:02:02 +0000
Message-ID: <532448.c4724011094@nixpkgs.nixlore.dev>
In-Reply-To: <532448@nixpkgs.nixlore.dev>
References: <532448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532448#issuecomment-4724011094
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532448`
Commit: [`734975319e0d280eee5c60a4cfe9361c6c5db5d0`](https://github.com/NixOS/nixpkgs/commit/734975319e0d280eee5c60a4cfe9361c6c5db5d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/734975319e0d280eee5c60a4cfe9361c6c5db5d0..pull/532448/head))
Merge: [`ee133cf34defc2615f0f9f8afc1416e661408e87`](https://github.com/NixOS/nixpkgs/commit/ee133cf34defc2615f0f9f8afc1416e661408e87)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/27649618476

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- vllm
- vllm.dist

  :x: 2 packages failed to build:

- python314Packages.syne-tune
- python314Packages.syne-tune.dist

  :white_check_mark: 8 packages built:

- python313Packages.daft
- python313Packages.daft.dist
- python313Packages.ray
- python313Packages.ray.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python314Packages.ray
- python314Packages.ray.dist

---

Error logs: `x86_64-linux`

python314Packages.syne-tune
<pre>../../nix/store/pp5xlkgilps1psv39q5z3v7fkx443y48-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/jit/_script.py:1482
  /nix/store/pp5xlkgilps1psv39q5z3v7fkx443y48-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/jit/_script.py:1482: DeprecationWarning: `torch.jit.script` is not supported in Python 3.14+ and may break. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

tst/blackbox_repository/test_surrogate.py::test_different_surrogates[surrogate0]
  /nix/store/axs9ydnqn5dbf10aap3508lg5xyd30vf-python3.14-scikit-learn-1.8.0/lib/python3.14/site-packages/sklearn/neural_network/_multilayer_perceptron.py:1775: DataConversionWarning: A column-vector y was passed when a 1d array was expected. Please change the shape of y to (n_samples, ), for example using ravel().
    y = column_or_1d(y, warn=True)

tst/blackbox_repository/test_surrogate.py::test_different_surrogates[surrogate0]
  /nix/store/axs9ydnqn5dbf10aap3508lg5xyd30vf-python3.14-scikit-learn-1.8.0/lib/python3.14/site-packages/sklearn/neural_network/_multilayer_perceptron.py:785: ConvergenceWarning: Stochastic Optimizer: Maximum iterations (200) reached and the optimization hasn&#x27;t converged yet.
    warnings.warn(

tst/experiments/test_plotting.py::test_filter_final_row_per_trial
  /build/source/syne_tune/experiments/util.py:24: FutureWarning: The provided callable &lt;built-in function max&gt; is currently using SeriesGroupBy.max. In a future version of pandas, the provided callable will be used directly. To keep current behavior pass the string &quot;max&quot; instead.
    max_time_in_trial = df_by_trial[ST_TUNER_TIME].transform(max)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tst/blackbox_repository/test_blackbox.py::test_blackbox_offline_serialization - Failed: Timeout (&gt;1.0s) from pytest-timeout.
===== 1 failed, 143 passed, 33 skipped, 4 deselected, 5 warnings in 20.43s =====</pre>

---
### `aarch64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- vllm
- vllm.dist

  :white_check_mark: 10 packages built:

- python313Packages.daft
- python313Packages.daft.dist
- python313Packages.ray
- python313Packages.ray.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python314Packages.ray
- python314Packages.ray.dist
- python314Packages.syne-tune
- python314Packages.syne-tune.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.ray
- python313Packages.ray.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python314Packages.ray
- python314Packages.ray.dist
- python314Packages.syne-tune
- python314Packages.syne-tune.dist
