From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamlit: 1.62.0 -> 1.66.1
Date: Mon, 14 Sep 2026 14:01:20 +0000
Message-ID: <561354.c5665195298@nixpkgs.nixlore.dev>
In-Reply-To: <561354@nixpkgs.nixlore.dev>
References: <561354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561354#issuecomment-5665195298
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561354`
Commit: `4f0f48b7c79bbffdf07f28dd9e3efb0c0b179f35`

---
### `x86_64-linux`

  :white_check_mark: 37 packages built:

- aider-chat-full
- aider-chat-with-browser
- mlflow-server
- python313Packages.cometx
- python313Packages.extra-streamlit-components
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.optuna-dashboard
- python313Packages.sagemaker-mlflow
- python313Packages.skops
- python313Packages.st-pages
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python313Packages.txtai
- python314Packages.cometx
- python314Packages.extra-streamlit-components
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.skops
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- python314Packages.txtai
- streamlit

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.skops
- python313Packages.txtai
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.skops
- python314Packages.txtai

  :white_check_mark: 24 packages built:

- aider-chat-full
- aider-chat-with-browser
- python313Packages.cometx
- python313Packages.extra-streamlit-components
- python313Packages.optuna-dashboard
- python313Packages.st-pages
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python314Packages.cometx
- python314Packages.extra-streamlit-components
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- streamlit

---
### `aarch64-darwin`

  :white_check_mark: 34 packages built:

- aider-chat-full
- aider-chat-with-browser
- mlflow-server
- python313Packages.cometx
- python313Packages.extra-streamlit-components
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.skops
- python313Packages.st-pages
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python314Packages.cometx
- python314Packages.extra-streamlit-components
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.skops
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- streamlit

---

python313Packages.skops
<pre>  /nix/store/l7mb8iiznx2f100xnpg2y92p0kz9a8rd-python3.13-scikit-learn-1.9.0/lib/python3.13/site-packages/sklearn/ensemble/_forest.py:993: RuntimeWarning: divide by zero encountered in log
    return np.log(proba)

skops/io/tests/test_persist.py::test_can_persist_fitted[GraphicalLassoCV(alphas=[1,2],cv=3,max_iter=5)]
  /nix/store/vlkbk5qk0n6w0gjkxwjqhydyhjlvff86-python3.13-numpy-2.5.2/lib/python3.13/site-packages/numpy/_core/_methods.py:188: RuntimeWarning: invalid value encountered in subtract
    x = um.subtract(arr, arrmean, out=...)

skops/io/tests/test_persist.py::test_can_persist_fitted[FunctionTransformer(func=&lt;ufunc&#x27;sqrt&#x27;&gt;,inverse_func=&lt;ufunc&#x27;square&#x27;&gt;)]
  /nix/store/l7mb8iiznx2f100xnpg2y92p0kz9a8rd-python3.13-scikit-learn-1.9.0/lib/python3.13/site-packages/sklearn/preprocessing/_function_transformer.py:381: RuntimeWarning: invalid value encountered in sqrt
    return func(X, **(kw_args if kw_args else {}))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skops/card/_model_card.py::skops.card._model_card.Card
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances - ValueError: invalid dims: array size defined by dims is larger than the max...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_multiple_permutation_importances - ValueError: invalid dims: array size defined by dims is larger than the max...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances - ValueError: invalid dims: array size defined by dims is larger than the max...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances_overwrite - ValueError: invalid dims: array size defined by dims is larger than the max...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances_with_description - ValueError: invalid dims: array size defined by dims is larger than the max...
= 6 failed, 1135 passed, 67 skipped, 4 deselected, 3 xfailed, 1 xpassed, 26 warnings in 679.37s (0:11:19) =</pre>

python314Packages.skops
<pre>  /nix/store/8pnivyk4b47k5mnhw98ch8q3gfxggqb2-python3.14-scikit-learn-1.9.0/lib/python3.14/site-packages/sklearn/ensemble/_forest.py:993: RuntimeWarning: divide by zero encountered in log
    return np.log(proba)

skops/io/tests/test_persist.py::test_can_persist_fitted[GraphicalLassoCV(alphas=[1,2],cv=3,max_iter=5)]
  /nix/store/za49as3p6bicgyqzm0v7d47v3c3qa9va-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/_methods.py:188: RuntimeWarning: invalid value encountered in subtract
    x = um.subtract(arr, arrmean, out=...)

skops/io/tests/test_persist.py::test_can_persist_fitted[FunctionTransformer(func=&lt;ufunc&#x27;sqrt&#x27;&gt;,inverse_func=&lt;ufunc&#x27;square&#x27;&gt;)]
  /nix/store/8pnivyk4b47k5mnhw98ch8q3gfxggqb2-python3.14-scikit-learn-1.9.0/lib/python3.14/site-packages/sklearn/preprocessing/_function_transformer.py:381: RuntimeWarning: invalid value encountered in sqrt
    return func(X, **(kw_args if kw_args else {}))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skops/card/_model_card.py::skops.card._model_card.Card
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances - ValueError: invalid dims: array size defined by dims is larger than the max...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_multiple_permutation_importances - ValueError: invalid dims: array size defined by dims is larger than the max...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances - ValueError: invalid dims: array size defined by dims is larger than the max...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances_overwrite - ValueError: invalid dims: array size defined by dims is larger than the max...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances_with_description - ValueError: invalid dims: array size defined by dims is larger than the max...
= 6 failed, 1135 passed, 67 skipped, 4 deselected, 3 xfailed, 1 xpassed, 26 warnings in 1191.06s (0:19:51) =</pre>
