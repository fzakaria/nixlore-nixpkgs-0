From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpyro: 0.21.0 -> 0.22.0
Date: Sat, 19 Sep 2026 15:59:41 +0000
Message-ID: <564941.c5743292698@nixpkgs.nixlore.dev>
In-Reply-To: <564941@nixpkgs.nixlore.dev>
References: <564941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564941#issuecomment-5743292698
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564941`
Commit: `95b501f5c3b763633a902ff52d48fb5b5cba4eae`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.flowjax
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.syne-tune

---

python313Packages.numpyro
<pre>=============================== warnings summary ===============================
test/contrib/test_tfp.py::test_dist_pytree
test/test_distributions.py::test_dist_shape[prepend_shape1-GaussianCopulaBeta-None-params55]
test/test_distributions.py::test_sample_gradient[GaussianCopulaBeta-None-params55]
test/test_distributions.py::test_dist_shape[prepend_shape0-GaussianCopulaBeta-None-params55]
test/test_distributions.py::test_log_prob[True-prepend_shape0-GaussianCopulaBeta-None-params55]
test/contrib/hsgp/test_approximation.py::test_kernel_approx_periodic[1d,w0=1.0]
test/test_distributions.py::test_log_prob[False-prepend_shape0-GaussianCopulaBeta-None-params55]
  /nix/store/nrami48ifjdclyvkw4mdvy1m2nwc727l-python3.13-tensorflow-probability-0.25.0/lib/python3.13/site-packages/tensorflow_probability/python/internal/backend/jax/ops.py:685: DeprecationWarning: jax.core.pytype_aval_mappings is deprecated.
    jax.core.pytype_aval_mappings[onp.ndarray])

test/contrib/test_tfp.py::test_logistic_regression
test/contrib/test_tfp.py::test_beta_bernoulli
  /nix/store/nrami48ifjdclyvkw4mdvy1m2nwc727l-python3.13-tensorflow-probability-0.25.0/lib/python3.13/site-packages/tensorflow_probability/python/internal/backend/jax/random_generators.py:285: DeprecationWarning: shape requires ndarray or scalar arguments, got &lt;class &#x27;NoneType&#x27;&gt; at position 0. In a future JAX release this will be an error.
    final_rank = max([len(shape), len(np.shape(minval)), len(np.shape(maxval))])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/infer/test_external_helpers.py::test_constrain_fn_two_batch_dims - AssertionError:
= 1 failed, 12987 passed, 5130 skipped, 64 xfailed, 95 xpassed, 9 warnings in 791.66s (0:13:11) =</pre>
