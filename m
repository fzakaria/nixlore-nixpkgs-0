From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Tue, 31 Mar 2026 22:44:46 +0000
Message-ID: <493089.r4040644971@nixpkgs.nixlore.dev>
In-Reply-To: <493089@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#pullrequestreview-4040644971
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result for [#493089](https://github.com/NixOS/nixpkgs/pull/493089)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493089`
Commit: [`81de696839d78fab844151e67bf4357e45c675b7`](https://github.com/NixOS/nixpkgs/commit/81de696839d78fab844151e67bf4357e45c675b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81de696839d78fab844151e67bf4357e45c675b7..pull/493089/head))
Merge: [`3dc0daf596372094d92d7053d331fe1d7d67da62`](https://github.com/NixOS/nixpkgs/commit/3dc0daf596372094d92d7053d331fe1d7d67da62)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/23822279727

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.modal
- python313Packages.modal.dist
- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python313Packages.types-certifi
- python313Packages.types-certifi.dist
- python314Packages.modal
- python314Packages.modal.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist
- python314Packages.types-certifi
- python314Packages.types-certifi.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.modal
- python313Packages.modal.dist
- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python313Packages.types-certifi
- python313Packages.types-certifi.dist
- python314Packages.modal
- python314Packages.modal.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist
- python314Packages.types-certifi
- python314Packages.types-certifi.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- python313Packages.modal
- python313Packages.modal.dist
- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python313Packages.types-certifi
- python313Packages.types-certifi.dist
- python314Packages.modal
- python314Packages.modal.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist
- python314Packages.types-certifi
- python314Packages.types-certifi.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.modal
- python313Packages.modal.dist

  :white_check_mark: 10 packages built:

- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python313Packages.types-certifi
- python313Packages.types-certifi.dist
- python314Packages.modal
- python314Packages.modal.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist
- python314Packages.types-certifi
- python314Packages.types-certifi.dist

---

Error logs: `aarch64-darwin`

python313Packages.modal
<pre>    return self._jws.encode(

test/async_utils_test.py::test_task_context_cancellation_timeout
  /nix/build/nix-5854-890144337/source/py/modal/_utils/async_utils.py:495: UserWarning: Internal warning: Tasks did not cancel in a timely manner: [&lt;Task cancelled name=&#x27;Task-3285&#x27; coro=&lt;test_task_context_cancellation_timeout.&lt;locals&gt;.task_with_slow_cleanup() done, defined at /nix/build/nix-5854-890144337/source/py/test/async_utils_test.py:1513&gt;&gt;]
    warnings.warn(f&quot;Internal warning: Tasks did not cancel in a timely manner: {cancelled_tasks}&quot;)

test/image_test.py::test_logs
  test/image_test.py:1753: PytestWarning: The test &lt;Function test_logs&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pytest.mark.asyncio

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_heartbeats passed 1 out of the required 1 times. Success!
test_multi_resolve_sequential_loads_once passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED test/async_utils_test.py::test_sigint_run_async_gen_shuts_down_gracefully - AssertionError: assert &#x27;KeyboardInterrupt&#x27; == &#x27;cancel&#x27;
= 1 failed, 1542 passed, 8 skipped, 4 deselected, 1005 warnings in 186.01s (0:03:06) =</pre>

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
