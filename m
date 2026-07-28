From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioprometheus: unstable-2023-03-14 -> 22.5.0-unstable-2023-12-27
Date: Tue, 28 Jul 2026 23:20:23 +0000
Message-ID: <546859.c5110770500@nixpkgs.nixlore.dev>
In-Reply-To: <546859@nixpkgs.nixlore.dev>
References: <546859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546859#issuecomment-5110770500
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 546859`
Commit: [`691abb4e353843544bd5c9c2f35fe790a67f70e3`](https://github.com/NixOS/nixpkgs/commit/691abb4e353843544bd5c9c2f35fe790a67f70e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/691abb4e353843544bd5c9c2f35fe790a67f70e3..pull/546859/head))
Merge: [`e6af5be6bdd81fcc7e82ac3e4b210bd9c46eaf26`](https://github.com/NixOS/nixpkgs/commit/e6af5be6bdd81fcc7e82ac3e4b210bd9c46eaf26)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/30407171171

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist

  :white_check_mark: 4 packages built:

- python313Packages.aioprometheus
- python313Packages.aioprometheus.dist
- python314Packages.aioprometheus
- python314Packages.aioprometheus.dist

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist

  :white_check_mark: 4 packages built:

- python313Packages.aioprometheus
- python313Packages.aioprometheus.dist
- python314Packages.aioprometheus
- python314Packages.aioprometheus.dist

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- python314Packages.aioprometheus
- python314Packages.aioprometheus.dist

  :white_check_mark: 2 packages built:

- python313Packages.aioprometheus
- python313Packages.aioprometheus.dist

---

Error logs: `aarch64-darwin`

python314Packages.aioprometheus
<pre>tests/test_decorators.py::TestDecorators::test_timer
tests/test_decorators.py::TestDecorators::test_timer
tests/test_decorators.py::TestDecorators::test_timer
tests/test_decorators.py::TestDecorators::test_timer
  /nix/store/d4glpds266hwqqdi9di2j82x9dda2cyp-python3.14-aioprometheus-22.5.0-unstable-2023-12-27/lib/python3.14/site-packages/aioprometheus/decorators.py:62: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(func):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pusher.py::TestPusher::test_grouping_key - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
FAILED tests/test_pusher.py::TestPusher::test_grouping_key_with_empty_value - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
FAILED tests/test_pusher.py::TestPusher::test_grouping_key_with_value_containing_slash - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
FAILED tests/test_pusher.py::TestPusher::test_push_add - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
FAILED tests/test_pusher.py::TestPusher::test_push_delete - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
FAILED tests/test_pusher.py::TestPusher::test_push_job_ping - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
FAILED tests/test_pusher.py::TestPusher::test_push_job_ping_victoriametrics - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
FAILED tests/test_pusher.py::TestPusher::test_push_replace - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
FAILED tests/test_pusher.py::TestPusher::test_push_timeout - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
FAILED tests/test_pusher.py::TestPusherBasicAuth::test_push_job_ping_with_auth - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
================= 10 failed, 110 passed, 14 warnings in 1.81s ==================</pre>
