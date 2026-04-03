From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.unsloth: 2026.3.8 -> 2026.4.1
Date: Fri, 03 Apr 2026 13:35:22 +0000
Message-ID: <506250.c4183511139@nixpkgs.nixlore.dev>
In-Reply-To: <506250@nixpkgs.nixlore.dev>
References: <506250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506250#issuecomment-4183511139
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506250`
Commit: [`4abcd3f0e7e9da212a5b6bb245a4a68a02adf55a`](https://github.com/NixOS/nixpkgs/commit/4abcd3f0e7e9da212a5b6bb245a4a68a02adf55a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4abcd3f0e7e9da212a5b6bb245a4a68a02adf55a..pull/506250/head))
Merge: [`ed971839c17ebe0be655cef74bec93cc6d0e0f60`](https://github.com/NixOS/nixpkgs/commit/ed971839c17ebe0be655cef74bec93cc6d0e0f60)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/23944554108

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python314Packages.torchtitan
- python314Packages.torchtitan.dist
- python314Packages.trl
- python314Packages.trl.dist
- python314Packages.tyro
- python314Packages.tyro.dist

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python314Packages.trl
- python314Packages.trl.dist

  :white_check_mark: 8 packages built:

- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python314Packages.torchtitan
- python314Packages.torchtitan.dist
- python314Packages.tyro
- python314Packages.tyro.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.tyro
- python313Packages.tyro.dist
- python314Packages.tyro
- python314Packages.tyro.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python314Packages.torchtitan
- python314Packages.torchtitan.dist

  :white_check_mark: 8 packages built:

- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python314Packages.trl
- python314Packages.trl.dist
- python314Packages.tyro
- python314Packages.tyro.dist

---

Error logs: `aarch64-darwin`

python313Packages.torchtitan
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/y0sxbbv2vm31nagmmcisqb9zdj5h9cjc-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/__init__.py&quot;, line 10, in &lt;module&gt;
    import torchtitan.components.quantization  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/y0sxbbv2vm31nagmmcisqb9zdj5h9cjc-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/components/quantization/__init__.py&quot;, line 61, in &lt;module&gt;
    import torchtitan.components.quantization.float8  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/y0sxbbv2vm31nagmmcisqb9zdj5h9cjc-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/components/quantization/float8.py&quot;, line 18, in &lt;module&gt;
    from torchtitan.models.moe.utils import set_token_group_alignment_size_m
  File &quot;/nix/store/y0sxbbv2vm31nagmmcisqb9zdj5h9cjc-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/__init__.py&quot;, line 7, in &lt;module&gt;
    from .moe import build_moe, FeedForward, MoE, MoEArgs
  File &quot;/nix/store/y0sxbbv2vm31nagmmcisqb9zdj5h9cjc-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/moe.py&quot;, line 18, in &lt;module&gt;
    from .utils import indices_padding_wrapper
  File &quot;/nix/store/y0sxbbv2vm31nagmmcisqb9zdj5h9cjc-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/utils.py&quot;, line 13, in &lt;module&gt;
    from .kernels import generate_permute_indices
  File &quot;/nix/store/y0sxbbv2vm31nagmmcisqb9zdj5h9cjc-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/kernels.py&quot;, line 8, in &lt;module&gt;
    import triton
ModuleNotFoundError: No module named &#x27;triton&#x27;</pre>

python314Packages.torchtitan
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/9qfcfzk391aw71drpaqd220p796i03cg-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/__init__.py&quot;, line 10, in &lt;module&gt;
    import torchtitan.components.quantization  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9qfcfzk391aw71drpaqd220p796i03cg-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/components/quantization/__init__.py&quot;, line 61, in &lt;module&gt;
    import torchtitan.components.quantization.float8  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9qfcfzk391aw71drpaqd220p796i03cg-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/components/quantization/float8.py&quot;, line 18, in &lt;module&gt;
    from torchtitan.models.moe.utils import set_token_group_alignment_size_m
  File &quot;/nix/store/9qfcfzk391aw71drpaqd220p796i03cg-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/__init__.py&quot;, line 7, in &lt;module&gt;
    from .moe import build_moe, FeedForward, MoE, MoEArgs
  File &quot;/nix/store/9qfcfzk391aw71drpaqd220p796i03cg-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/moe.py&quot;, line 18, in &lt;module&gt;
    from .utils import indices_padding_wrapper
  File &quot;/nix/store/9qfcfzk391aw71drpaqd220p796i03cg-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/utils.py&quot;, line 13, in &lt;module&gt;
    from .kernels import generate_permute_indices
  File &quot;/nix/store/9qfcfzk391aw71drpaqd220p796i03cg-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/kernels.py&quot;, line 8, in &lt;module&gt;
    import triton
ModuleNotFoundError: No module named &#x27;triton&#x27;</pre>
