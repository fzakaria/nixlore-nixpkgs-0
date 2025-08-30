From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.syne-tune: init at 0.14.2
Date: Sat, 30 Aug 2025 09:32:37 +0000
Message-ID: <438533.c3239148581@nixpkgs.nixlore.dev>
In-Reply-To: <438533@nixpkgs.nixlore.dev>
References: <438533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438533#issuecomment-3239148581
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438533`

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/17342125896

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.syne-tune
- python312Packages.syne-tune.dist

  :white_check_mark: 2 packages built:

- python313Packages.syne-tune
- python313Packages.syne-tune.dist

---

Error logs: `x86_64-linux`

python312Packages.syne-tune
<pre>tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /build/source/tst/schedulers/test_botorch_transfer.py:44: DeprecationWarning: Bitwise inversion '~' on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the 'not' operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    return ((encoding >= 0) & (encoding <= 1) & ~pd.isna(encoding)).all()

tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list0]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list1]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /build/source/tst/schedulers/test_botorch_transfer.py:95: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
    for encoding in np.array(scheduler.searcher._config_to_feature_matrix(old_confs)):

tst/test_config_space.py::test_convert_config_space
tst/test_config_space.py::test_convert_config_space
  /nix/store/f84zsc3qnqscriz65by22lj95s11z0g1-python3.12-ray-2.49.0/lib/python3.12/site-packages/ray/tune/search/sample.py:178: RayDeprecationWarning: The `base` argument is deprecated. Please remove it as it is not actually needed in this method.
    _warn_for_base()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tst/experiments/test_plotting.py::test_filter_final_row_per_trial - Failed: Timeout (>1.0s) from pytest-timeout.
= 1 failed, 553 passed, 87 skipped, 4 deselected, 21 warnings in 104.05s (0:01:44) =</pre>

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.syne-tune
- python312Packages.syne-tune.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.syne-tune
- python312Packages.syne-tune.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
