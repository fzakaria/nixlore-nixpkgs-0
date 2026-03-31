From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlx: 0.30.5 -> 0.31.1
Date: Tue, 31 Mar 2026 01:33:37 +0000
Message-ID: <504828.c4159207586@nixpkgs.nixlore.dev>
In-Reply-To: <504828@nixpkgs.nixlore.dev>
References: <504828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504828#issuecomment-4159207586
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504828`
Commit: `a4655a9b7ddb45a7f6814d20de67c75af1dd0d2b`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- ramalama
- ramalama.dist

  :white_check_mark: 8 packages built:

- python313Packages.mflux
- python313Packages.mflux.dist
- python313Packages.mlx
- python313Packages.mlx.dist
- python314Packages.mflux
- python314Packages.mflux.dist
- python314Packages.mlx
- python314Packages.mlx.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- ramalama
- ramalama.dist

  :white_check_mark: 8 packages built:

- python313Packages.mflux
- python313Packages.mflux.dist
- python313Packages.mlx
- python313Packages.mlx.dist
- python314Packages.mflux
- python314Packages.mflux.dist
- python314Packages.mlx
- python314Packages.mlx.dist

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mlx-vlm
- python313Packages.mlx-vlm.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.mlx-vlm
- python314Packages.mlx-vlm.dist
- python314Packages.xgrammar
- python314Packages.xgrammar.dist
- ramalama
- ramalama.dist

  :white_check_mark: 8 packages built:

- python313Packages.mflux
- python313Packages.mflux.dist
- python313Packages.mlx
- python313Packages.mlx.dist
- python314Packages.mflux
- python314Packages.mflux.dist
- python314Packages.mlx
- python314Packages.mlx.dist

---

Error logs: `x86_64-linux`

python313Packages.mlx-lm
<pre>            base=self.base,
            scale=self.scale,
            offset=offset,
        )
E       ValueError: [rope] dims must be positive but got 0.

/nix/store/r9alyzkcxz09zmqp1jq25ajrm7i2a1s8-python3.13-mlx-0.31.1/lib/python3.13/site-packages/mlx/nn/layers/positional_encoding.py:47: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SUBFAILED[Testing glm4] (model_type=&#x27;glm4&#x27;) tests/test_models.py::TestModels::test_all_models - ValueError: [rope] dims must be positive but got 0.
SUBFAILED[Testing glm4_moe] (model_type=&#x27;glm4_moe&#x27;) tests/test_models.py::TestModels::test_all_models - ValueError: [rope] dims must be positive but got 0.
===== 2 failed, 96 passed, 1 skipped, 26 deselected, 2 warnings in 10.30s ======
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.mlx-lm
<pre>            base=self.base,
            scale=self.scale,
            offset=offset,
        )
E       ValueError: [rope] dims must be positive but got 0.

/nix/store/l2ppcnm3f8lfkmkchsax38i1hfgjii4w-python3.14-mlx-0.31.1/lib/python3.14/site-packages/mlx/nn/layers/positional_encoding.py:47: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SUBFAILED[Testing glm4] (model_type=&#x27;glm4&#x27;) tests/test_models.py::TestModels::test_all_models - ValueError: [rope] dims must be positive but got 0.
SUBFAILED[Testing glm4_moe] (model_type=&#x27;glm4_moe&#x27;) tests/test_models.py::TestModels::test_all_models - ValueError: [rope] dims must be positive but got 0.
===== 2 failed, 96 passed, 1 skipped, 26 deselected, 2 warnings in 10.85s ======
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---

Error logs: `aarch64-darwin`

python313Packages.mlx-lm
<pre>            base=self.base,
            scale=self.scale,
            offset=offset,
        )
E       ValueError: [rope] dims must be positive but got 0.

/nix/store/30lk1vr8xdp2k9lv8vnhrkd00k8kc13d-python3.13-mlx-0.31.1/lib/python3.13/site-packages/mlx/nn/layers/positional_encoding.py:47: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SUBFAILED[Testing glm4] (model_type=&#x27;glm4&#x27;) tests/test_models.py::TestModels::test_all_models - ValueError: [rope] dims must be positive but got 0.
SUBFAILED[Testing glm4_moe] (model_type=&#x27;glm4_moe&#x27;) tests/test_models.py::TestModels::test_all_models - ValueError: [rope] dims must be positive but got 0.
===== 2 failed, 96 passed, 1 skipped, 26 deselected, 2 warnings in 13.46s ======
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.mlx-lm
<pre>            base=self.base,
            scale=self.scale,
            offset=offset,
        )
E       ValueError: [rope] dims must be positive but got 0.

/nix/store/qkhkxyv403wp61mihbdgj56610hbkgrj-python3.14-mlx-0.31.1/lib/python3.14/site-packages/mlx/nn/layers/positional_encoding.py:47: ValueError
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SUBFAILED[Testing glm4] (model_type=&#x27;glm4&#x27;) tests/test_models.py::TestModels::test_all_models - ValueError: [rope] dims must be positive but got 0.
SUBFAILED[Testing glm4_moe] (model_type=&#x27;glm4_moe&#x27;) tests/test_models.py::TestModels::test_all_models - ValueError: [rope] dims must be positive but got 0.
===== 2 failed, 96 passed, 1 skipped, 26 deselected, 2 warnings in 15.09s ======
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
