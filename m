From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: 2.52.0 -> 2.52.1
Date: Fri, 28 Nov 2025 22:29:55 +0000
Message-ID: <466057.c3590640472@nixpkgs.nixlore.dev>
In-Reply-To: <466057@nixpkgs.nixlore.dev>
References: <466057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466057#issuecomment-3590640472
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466057`
Commit: `86a4d0e0ce6b75a4893f818c0d02654e99ae49b2`

---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.ray
- python312Packages.ray.dist
- python312Packages.syne-tune
- python312Packages.syne-tune.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.ray
- python313Packages.ray.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.ray
- python312Packages.ray.dist
- python312Packages.syne-tune
- python312Packages.syne-tune.dist
- python313Packages.ray
- python313Packages.ray.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.syne-tune
- python312Packages.syne-tune.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist

  :white_check_mark: 4 packages built:

- python312Packages.ray
- python312Packages.ray.dist
- python313Packages.ray
- python313Packages.ray.dist

---

Error logs: `aarch64-darwin`

python312Packages.syne-tune
<pre>tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /nix/var/nix/builds/nix-36421-1229743934/source/tst/schedulers/test_botorch_transfer.py:44: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    return ((encoding &gt;= 0) &amp; (encoding &lt;= 1) &amp; ~pd.isna(encoding)).all()

tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list0]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list1]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /nix/var/nix/builds/nix-36421-1229743934/source/tst/schedulers/test_botorch_transfer.py:95: DeprecationWarning: __array__ implementation doesn&#x27;t accept a copy keyword, so passing copy=False failed. __array__ must implement &#x27;dtype&#x27; and &#x27;copy&#x27; keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
    for encoding in np.array(scheduler.searcher._config_to_feature_matrix(old_confs)):

tst/test_config_space.py::test_convert_config_space
tst/test_config_space.py::test_convert_config_space
  /nix/store/2ik94nv19k1pywn5dzrnccq1fphjs8hm-python3.12-ray-2.52.1/lib/python3.12/site-packages/ray/tune/search/sample.py:178: RayDeprecationWarning: The `base` argument is deprecated. Please remove it as it is not actually needed in this method.
    _warn_for_base()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tst/schedulers/bayesopt/gpautograd/test_cholesky_factorization.py::test_cholesky_factorization - assert np.float64(1.0114686865847489e-12) &lt; 1e-12
==== 1 failed, 553 passed, 87 skipped, 4 deselected, 21 warnings in 52.37s =====</pre>

python313Packages.syne-tune
<pre>tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /nix/var/nix/builds/nix-36495-1987104556/source/tst/schedulers/test_botorch_transfer.py:44: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    return ((encoding &gt;= 0) &amp; (encoding &lt;= 1) &amp; ~pd.isna(encoding)).all()

tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list0]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list1]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /nix/var/nix/builds/nix-36495-1987104556/source/tst/schedulers/test_botorch_transfer.py:95: DeprecationWarning: __array__ implementation doesn&#x27;t accept a copy keyword, so passing copy=False failed. __array__ must implement &#x27;dtype&#x27; and &#x27;copy&#x27; keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
    for encoding in np.array(scheduler.searcher._config_to_feature_matrix(old_confs)):

tst/test_config_space.py::test_convert_config_space
tst/test_config_space.py::test_convert_config_space
  /nix/store/p0vk2pgwlrdlhqzygivqvhih0wg6dml4-python3.13-ray-2.52.1/lib/python3.13/site-packages/ray/tune/search/sample.py:178: RayDeprecationWarning: The `base` argument is deprecated. Please remove it as it is not actually needed in this method.
    _warn_for_base()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tst/schedulers/bayesopt/gpautograd/test_cholesky_factorization.py::test_cholesky_factorization - assert np.float64(1.0114686865847489e-12) &lt; 1e-12
==== 1 failed, 553 passed, 87 skipped, 4 deselected, 21 warnings in 49.38s =====</pre>
