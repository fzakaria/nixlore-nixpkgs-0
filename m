From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mhcflurry: 2.5.31 -> 2.5.36
Date: Fri, 04 Dec 2026 09:53:08 +0000
Message-ID: <597384.c7407947670@nixpkgs.nixlore.dev>
In-Reply-To: <597384@nixpkgs.nixlore.dev>
References: <597384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597384#issuecomment-7407947670
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597384`
Commit: `8f0b3e579dd5fb741b5989304b2b6980f0e690d8`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.mhcflurry
- python313Packages.mhcflurry

---

python314Packages.mhcflurry
<pre>    (0): Conv1d(16, 1, kernel_size=(1,), stride=(1,))
  )
  (output_layer): Linear(in_features=4, out_features=1, bias=True)
)
=============================== warnings summary ===============================
test/test_local_parallelism.py: 24 warnings
  /nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/multiprocessing/popen_fork.py:76: DeprecationWarning: This process (pid=703) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_audit_bugfixes_253.py::test_573_574_576_presentation_and_flanking_bugs - RuntimeError: all elements of input should be between 0 and 1
FAILED test/test_audit_bugfixes_256.py::test_575_predict_sequences_without_flanks_only_and_invalid_comparison_quantity - RuntimeError: all elements of input should be between 0 and 1
FAILED test/test_class1_processing_neural_network.py::test_small - RuntimeError: all elements of input should be between 0 and 1
FAILED test/test_processing_kernel_sweep.py::test_kernel_sweep_renderer_and_member_evaluation - ValueError: Invalid component scores: legacy_5aa__k05__member_00
FAILED test/test_processing_kernel_sweep.py::test_kernel_sweep_tiny_end_to_end_and_resume - subprocess.CalledProcessError: Command &#x27;[&#x27;mhcflurry&#x27;, &#x27;class1-train-process...
FAILED test/test_processing_recipe_sweep.py::test_ranking_confirmation_tiny_workflow - subprocess.CalledProcessError: Command &#x27;[&#x27;mhcflurry&#x27;, &#x27;class1-train-process...
FAILED test/test_processing_recipe_sweep.py::test_recipe_sweep_real_tiny_fit_and_frozen_folds - subprocess.CalledProcessError: Command &#x27;[&#x27;mhcflurry&#x27;, &#x27;class1-train-process...
FAILED test/test_train_processing_models_command.py::test_processing_probe_runs_validation_and_postfit_scoring - RuntimeError: all elements of input should be between 0 and 1
= 8 failed, 2082 passed, 13 skipped, 61 deselected, 24 warnings in 356.45s (0:05:56) =</pre>

python313Packages.mhcflurry
<pre>  )
  (output_layer): Linear(in_features=4, out_features=1, bias=True)
)
=============================== warnings summary ===============================
test/test_audit_bugfixes_253.py::test_573_574_576_presentation_and_flanking_bugs
test/test_audit_bugfixes_253.py::test_573_574_576_presentation_and_flanking_bugs
  /build/source/mhcflurry/class1_presentation_predictor.py:1609: UserWarning: No presentation predictor percentile rank information
    warnings.warn(msg)

test/test_local_parallelism.py: 28 warnings
  /nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=703) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_processing_kernel_sweep.py::test_kernel_sweep_tiny_end_to_end_and_resume - subprocess.CalledProcessError: Command &#x27;[&#x27;mhcflurry&#x27;, &#x27;class1-train-process...
FAILED test/test_processing_recipe_sweep.py::test_ranking_confirmation_tiny_workflow - subprocess.CalledProcessError: Command &#x27;[&#x27;mhcflurry&#x27;, &#x27;class1-train-process...
FAILED test/test_processing_recipe_sweep.py::test_recipe_sweep_real_tiny_fit_and_frozen_folds - subprocess.CalledProcessError: Command &#x27;[&#x27;mhcflurry&#x27;, &#x27;class1-train-process...
FAILED test/test_train_processing_models_command.py::test_processing_probe_runs_validation_and_postfit_scoring - RuntimeError: all elements of input should be between 0 and 1
= 4 failed, 2086 passed, 13 skipped, 61 deselected, 30 warnings in 354.46s (0:05:54) =</pre>
