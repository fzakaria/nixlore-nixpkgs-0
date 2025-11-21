From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: update dependencies
Date: Fri, 21 Nov 2025 07:17:47 +0000
Message-ID: <463583.c3561751519@nixpkgs.nixlore.dev>
In-Reply-To: <463583@nixpkgs.nixlore.dev>
References: <463583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463583#issuecomment-3561751519
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463583`
Commit: `73d68f90cf86fddf4460b7fb6ffebcc90ec6afd0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist

  :white_check_mark: 22 packages built:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist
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
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.ray
- python313Packages.ray.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python313Packages.vllm
- python313Packages.vllm.dist

---

Error logs: `x86_64-linux`

python313Packages.torchrl
<pre>SKIPPED [1] test/test_transforms.py:10176: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10831: no cuda device found
SKIPPED [1] test/test_transforms.py:11507: no dm_control detected
FAILED test/test_transforms.py::TestVecNorm::test_vecnorm_parallel_auto[5] - assert tensor([49.]) == ((5 * 11) + 2)
= 1 failed, 20927 passed, 3055 skipped, 2450 deselected, 82699 warnings in 1663.82s (0:27:43) =
BLAS : Bad memory unallocation! :  640  0x7ff52c000000
BLAS : Bad memory unallocation! :  640  0x7ff524000000
BLAS : Bad memory unallocation! :  640  0x7ff51c000000
BLAS : Bad memory unallocation! :  640  0x7ff50c000000
BLAS : Bad memory unallocation! :  640  0x7ff504000000
BLAS : Bad memory unallocation! :  640  0x7ff4fc000000
BLAS : Bad memory unallocation! :  640  0x7ff4f4000000
BLAS : Bad memory unallocation! :  640  0x7ff4d4000000
BLAS : Bad memory unallocation! :  640  0x7ff4ec000000
BLAS : Bad memory unallocation! :  640  0x7ff4e4000000
BLAS : Bad memory unallocation! :  640  0x7ff514000000
BLAS : Bad memory unallocation! :  640  0x7ff4dc000000
BLAS : Bad memory unallocation! :  640  0x7ff4a4000000
BLAS : Bad memory unallocation! :  640  0x7ff4bc000000
/nix/store/ab4v2qp7q426zrizz38d4jfx025xifdf-pytest-check-hook/nix-support/setup-hook: line 23: 3298985 Segmentation fault         (core dumped) /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
