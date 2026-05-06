From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hyper-connections: 0.4.7 -> 0.4.9; python3Packages.torch-einops-utils: init at 0.0.29
Date: Wed, 06 May 2026 06:32:03 +0000
Message-ID: <517146.c4385644953@nixpkgs.nixlore.dev>
In-Reply-To: <517146@nixpkgs.nixlore.dev>
References: <517146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517146#issuecomment-4385644953
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517146`
Commit: [`deb7fe62be579553c66c75225ae62b2f36fb2865`](https://github.com/NixOS/nixpkgs/commit/deb7fe62be579553c66c75225ae62b2f36fb2865) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/deb7fe62be579553c66c75225ae62b2f36fb2865..pull/517146/head))
Merge: [`854c188f89ca940116fc52342b8076e7eb880a55`](https://github.com/NixOS/nixpkgs/commit/854c188f89ca940116fc52342b8076e7eb880a55)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25419738794

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.torch-einops-utils
- python313Packages.torch-einops-utils.dist
- python314Packages.hyper-connections
- python314Packages.hyper-connections.dist
- python314Packages.local-attention
- python314Packages.local-attention.dist
- python314Packages.torch-einops-utils
- python314Packages.torch-einops-utils.dist

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python314Packages.hyper-connections
- python314Packages.hyper-connections.dist
- python314Packages.local-attention
- python314Packages.local-attention.dist

  :white_check_mark: 4 packages built:

- python313Packages.torch-einops-utils
- python313Packages.torch-einops-utils.dist
- python314Packages.torch-einops-utils
- python314Packages.torch-einops-utils.dist

---

Error logs: `aarch64-linux`

python313Packages.hyper-connections
<pre>=================================== FAILURES ===================================
__________________________ test_mhc_dtype_restoration __________________________

    def test_mhc_dtype_restoration():
        from hyper_connections.manifold_constrained_hyper_connections import ManifoldConstrainedHyperConnections

        mhc = ManifoldConstrainedHyperConnections(
            num_residual_streams = 4,
            dim = 64,
            add_branch_out_to_residual = True
        )

&gt;       residual = torch.randn(4, 1, 64).half()
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: Failed to initialize cpuinfo!

tests/test_hyper_connections.py:200: RuntimeError
=========================== short test summary info ============================
FAILED tests/test_hyper_connections.py::test_mhc_dtype_restoration - RuntimeError: Failed to initialize cpuinfo!
=================== 1 failed, 47 passed, 1 skipped in 8.74s ====================</pre>

python314Packages.hyper-connections
<pre>=================================== FAILURES ===================================
__________________________ test_mhc_dtype_restoration __________________________

    def test_mhc_dtype_restoration():
        from hyper_connections.manifold_constrained_hyper_connections import ManifoldConstrainedHyperConnections

        mhc = ManifoldConstrainedHyperConnections(
            num_residual_streams = 4,
            dim = 64,
            add_branch_out_to_residual = True
        )

&gt;       residual = torch.randn(4, 1, 64).half()
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: Failed to initialize cpuinfo!

tests/test_hyper_connections.py:200: RuntimeError
=========================== short test summary info ============================
FAILED tests/test_hyper_connections.py::test_mhc_dtype_restoration - RuntimeError: Failed to initialize cpuinfo!
=================== 1 failed, 47 passed, 1 skipped in 8.63s ====================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.torch-einops-utils
- python313Packages.torch-einops-utils.dist
- python314Packages.hyper-connections
- python314Packages.hyper-connections.dist
- python314Packages.local-attention
- python314Packages.local-attention.dist
- python314Packages.torch-einops-utils
- python314Packages.torch-einops-utils.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.torch-einops-utils
- python313Packages.torch-einops-utils.dist
- python314Packages.hyper-connections
- python314Packages.hyper-connections.dist
- python314Packages.local-attention
- python314Packages.local-attention.dist
- python314Packages.torch-einops-utils
- python314Packages.torch-einops-utils.dist
