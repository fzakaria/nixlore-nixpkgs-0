From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioprometheus: unstable-2023-03-14 -> 22.5.0-unstable-2023-12-27
Date: Sat, 29 Aug 2026 16:25:40 +0000
Message-ID: <546859.c5463529902@nixpkgs.nixlore.dev>
In-Reply-To: <546859@nixpkgs.nixlore.dev>
References: <546859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546859#issuecomment-5463529902
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546859`
Commit: `c5c948b0ab2728590950871ff3432b8f30b3ebb4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.torchrl

  :white_check_mark: 5 packages built:

- python313Packages.aioprometheus
- python313Packages.kserve
- python313Packages.vllm
- python314Packages.aioprometheus
- vllm

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.aioprometheus
- python314Packages.aioprometheus

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- python313Packages.aioprometheus
- python314Packages.aioprometheus

---

python313Packages.torchrl
<pre>FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_service_execution_error - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiAsyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiAsyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiSyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiSyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[MultiProcessWeightSyncScheme-MultiAsyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[MultiProcessWeightSyncScheme-MultiAsyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[MultiProcessWeightSyncScheme-MultiSyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[MultiProcessWeightSyncScheme-MultiSyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[SharedMemWeightSyncScheme-MultiAsyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[SharedMemWeightSyncScheme-MultiAsyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[SharedMemWeightSyncScheme-MultiSyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[SharedMemWeightSyncScheme-MultiSyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestSyncCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestSyncCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestSyncCollector::test_collector_shutdown_clears_python_processes[True] - AssertionError: Leaked python processes detected after collector.shutdown().
= 19 failed, 22844 passed, 3316 skipped, 2560 deselected, 7 xfailed, 43119 warnings, 36 rerun in 14868.45s (4:07:48) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
