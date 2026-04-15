From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latex2mathml: 3.78.1 -> 3.79.0, use finalAttrs
Date: Wed, 15 Apr 2026 01:08:07 +0000
Message-ID: <501341.c4248428765@nixpkgs.nixlore.dev>
In-Reply-To: <501341@nixpkgs.nixlore.dev>
References: <501341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501341#issuecomment-4248428765
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501341`
Commit: `cc8738df4d38c8baea83da91dc33658365f340b1`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist

  :white_check_mark: 22 packages built:

- latex2mathml (python313Packages.latex2mathml)
- latex2mathml.dist (python313Packages.latex2mathml.dist)
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.schemdraw
- python313Packages.schemdraw.dist
- python313Packages.ziamath
- python313Packages.ziamath.dist
- python314Packages.deepsearch-toolkit
- python314Packages.deepsearch-toolkit.dist
- python314Packages.docling-core
- python314Packages.docling-core.dist
- python314Packages.latex2mathml
- python314Packages.latex2mathml.dist
- python314Packages.schemdraw
- python314Packages.schemdraw.dist
- python314Packages.ziamath
- python314Packages.ziamath.dist

---

Error logs: `x86_64-linux`

python313Packages.docling-ibm-models
<pre>collecting ...
collecting 0 items / 1 error
collecting 6 items / 1 error
collected 8 items / 1 error / 4 deselected / 4 selected

==================================== ERRORS ====================================
____________ ERROR collecting tests/test_code_formula_predictor.py _____________
tests/test_code_formula_predictor.py:10: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.code_formula_predictor import CodeFormulaPredictor
docling_ibm_models/code_formula_model/code_formula_predictor.py:15: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.models.sam_opt_image_processor import (
docling_ibm_models/code_formula_model/models/sam_opt_image_processor.py:31: in &lt;module&gt;
    AutoImageProcessor.register(
/nix/store/y5mrlrm4wimf0yy0y9jy0j8p34k54m8y-python3.13-transformers-5.5.0/lib/python3.13/site-packages/transformers/models/auto/image_processing_auto.py:811: in register
    raise ValueError(
E   ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
=========================== short test summary info ============================
ERROR tests/test_code_formula_predictor.py - ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 4 deselected, 1 error in 6.06s ========================</pre>

python314Packages.docling-ibm-models
<pre>collecting ...
collecting 0 items / 1 error
collecting 6 items / 1 error
collected 8 items / 1 error / 4 deselected / 4 selected

==================================== ERRORS ====================================
____________ ERROR collecting tests/test_code_formula_predictor.py _____________
tests/test_code_formula_predictor.py:10: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.code_formula_predictor import CodeFormulaPredictor
docling_ibm_models/code_formula_model/code_formula_predictor.py:15: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.models.sam_opt_image_processor import (
docling_ibm_models/code_formula_model/models/sam_opt_image_processor.py:31: in &lt;module&gt;
    AutoImageProcessor.register(
/nix/store/n9430aa8hnplzps5i93kl1xrngvvln72-python3.14-transformers-5.5.0/lib/python3.14/site-packages/transformers/models/auto/image_processing_auto.py:811: in register
    raise ValueError(
E   ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
=========================== short test summary info ============================
ERROR tests/test_code_formula_predictor.py - ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 4 deselected, 1 error in 5.77s ========================</pre>
