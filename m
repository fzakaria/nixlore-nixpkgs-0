From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: 0.30.1 -> 0.30.3
Date: Thu, 22 Jan 2026 22:44:54 +0000
Message-ID: <482146.c3787114057@nixpkgs.nixlore.dev>
In-Reply-To: <482146@nixpkgs.nixlore.dev>
References: <482146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482146#issuecomment-3787114057
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482146`
Commit: `6ce9df3458a04f51559f04eeaef97ddaa12c0391`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- exo
- exo.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- ramalama
- ramalama.dist

  :white_check_mark: 6 packages built:

- python313Packages.mlx
- python313Packages.mlx.dist
- python314Packages.mlx
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.mlx.dist

---

Error logs: `x86_64-linux`

python313Packages.mlx-lm
<pre>tests/test_evaluate.py:8: in &lt;module&gt;
    from mlx_lm.evaluate import MLXLM
mlx_lm/evaluate.py:23: in &lt;module&gt;
    from lm_eval.models import huggingface
/nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/__init__.py:1: in &lt;module&gt;
    from . import (
/nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/anthropic_llms.py:10: in &lt;module&gt;
    from lm_eval.models.openai_completions import LocalCompletionsAPI
/nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/openai_completions.py:8: in &lt;module&gt;
    from lm_eval.models.api_models import TemplateAPI
/nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/api_models.py:104: in &lt;module&gt;
    class TemplateAPI(TemplateLM):
/nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/api_models.py:451: in TemplateAPI
    session: ClientSession,
             ^^^^^^^^^^^^^
E   NameError: name &#x27;ClientSession&#x27; is not defined
=========================== short test summary info ============================
ERROR tests/test_evaluate.py - NameError: name &#x27;ClientSession&#x27; is not defined
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 22 deselected, 1 error in 3.71s ========================</pre>
