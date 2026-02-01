From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.numpyro: 0.19.0 -> 0.20.0
Date: Sun, 01 Feb 2026 15:57:30 +0000
Message-ID: <485916.c3831285327@nixpkgs.nixlore.dev>
In-Reply-To: <485916@nixpkgs.nixlore.dev>
References: <485916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485916#issuecomment-3831285327
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485916`
Commit: `cb186a6109d6d4f4fc1ee416544291c5959b28de`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist

  :white_check_mark: 10 packages built:

- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.pymc
- python313Packages.pymc.dist

---

Error logs: `x86_64-linux`

python313Packages.flowjax
<pre>FAILED tests/test_experimental/test_numpyro.py::test_distribution_to_numpyro[sample_shape0-distribution3] - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_distribution_to_numpyro[sample_shape1-distribution3] - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_distribution_to_numpyro[sample_shape1-distribution1] - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_vi_plate - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_distribution_to_numpyro[sample_shape1-distribution2] - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_distribution_to_numpyro[sample_shape0-distribution0] - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_vi - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_BijectionToNumpyro_unconditional - AttributeError: property &#x27;domain&#x27; of &#x27;_BijectionToNumpyro&#x27; object has no se...
FAILED tests/test_experimental/test_numpyro.py::test_callable_params - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_transformed_reparam - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_conditional_vi - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_distribution_to_numpyro[sample_shape0-distribution2] - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_distribution_to_numpyro[sample_shape1-distribution0] - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_conditional_sample_and_log_prob_with_intermediates - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_invalid_domains_BijectionToNumpyro - AttributeError: property &#x27;domain&#x27; of &#x27;_BijectionToNumpyro&#x27; object has no se...
FAILED tests/test_experimental/test_numpyro.py::test_log_prob_inverse_only - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_batched_condition - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_sampling_forward_only - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
FAILED tests/test_experimental/test_numpyro.py::test_expected_elbo - AttributeError: property &#x27;support&#x27; of &#x27;_DistributionToNumpyro&#x27; object has n...
======================= 21 failed, 342 passed in 53.12s ========================</pre>
