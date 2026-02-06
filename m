From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistralai: 1.11.1 -> 1.12.0
Date: Fri, 06 Feb 2026 08:56:22 +0000
Message-ID: <487388.r3761638897@nixpkgs.nixlore.dev>
In-Reply-To: <487388@nixpkgs.nixlore.dev>
References: <487388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487388#pullrequestreview-3761638897
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#487388](https://github.com/NixOS/nixpkgs/pull/487388)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487388`
Commit: [`e0c37ae6954bddedd853d166ccbca2b4ec56f174`](https://github.com/NixOS/nixpkgs/commit/e0c37ae6954bddedd853d166ccbca2b4ec56f174) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0c37ae6954bddedd853d166ccbca2b4ec56f174..pull/487388/head))
Merge: [`96f4cd7b4d59ea26bf9bc6fc020fc1206330b3dc`](https://github.com/NixOS/nixpkgs/commit/96f4cd7b4d59ea26bf9bc6fc020fc1206330b3dc)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/21725314224

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist

  :white_check_mark: 14 packages built:

- mistral-vibe
- mistral-vibe.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.mistralai
- python313Packages.mistralai.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python314Packages.mistralai
- python314Packages.mistralai.dist
- vllm
- vllm.dist

---

Error logs: `x86_64-linux`

python313Packages.torchrl
<pre>SKIPPED [8] test/test_transforms.py:9186: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9233: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9417: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9498: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9824: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10061: CUDA not available
SKIPPED [1] test/test_transforms.py:10061: MPS not available
SKIPPED [1] test/test_transforms.py:10296: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10955: no cuda device found
SKIPPED [1] test/test_transforms.py:11631: no dm_control detected
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_multiple_executions - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_collectors.py::TestCollectorGeneric::test_env_that_errors[MultiSyncCollector] - ValueError: process object is closed
FAILED test/test_collectors.py::TestCollectorGeneric::test_multi_sync_data_collector_ordering[stack-True-8-5] - assert tensor(False)
 +  where tensor(False) = &lt;built-in method all of Tensor object at 0x7fff4444d630&gt;()
 +    where &lt;built-in method all of Tensor object at 0x7fff4444d630&gt; = tensor([ 3, -1, -1, -1, -1]) != -1.all
FAILED test/test_collectors.py::TestCollectorGeneric::test_multi_sync_data_collector_ordering[-1-True-8-5] - assert tensor(False)
 +  where tensor(False) = &lt;built-in method all of Tensor object at 0x7fff4488b340&gt;()
 +    where &lt;built-in method all of Tensor object at 0x7fff4488b340&gt; = tensor([ 1, -1, -1, -1, -1]) != -1.all
= 4 failed, 21151 passed, 3090 skipped, 2456 deselected, 82770 warnings in 3647.17s (1:00:47) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- mistral-vibe
- mistral-vibe.dist
- python313Packages.mistralai
- python313Packages.mistralai.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python314Packages.mistralai
- python314Packages.mistralai.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- mistral-vibe
- mistral-vibe.dist
- python313Packages.mistralai
- python313Packages.mistralai.dist
- python314Packages.mistralai
- python314Packages.mistralai.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- mistral-vibe
- mistral-vibe.dist
- python313Packages.mistralai
- python313Packages.mistralai.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python314Packages.mistralai
- python314Packages.mistralai.dist
