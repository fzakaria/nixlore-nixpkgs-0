From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lark-oapi: 1.7.1 -> 1.7.2
Date: Thu, 20 Aug 2026 11:49:49 +0000
Message-ID: <552096.c5355455339@nixpkgs.nixlore.dev>
In-Reply-To: <552096@nixpkgs.nixlore.dev>
References: <552096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552096#issuecomment-5355455339
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552096`
Commit: `417f6f6fdbe63f1cafffe613d06aaf76c84aae51`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.lark-oapi

  :white_check_mark: 1 package built:

- python313Packages.lark-oapi

---

python314Packages.lark-oapi
<pre>E        +    where is_alive = &lt;Thread(Thread-5 (run_start), started 140736875980480)&gt;.is_alive

lark_oapi/channel/tests/test_client_lifecycle.py:282: AssertionError
=============================== warnings summary ===============================
lark_oapi/ws/pb/google/protobuf/internal/well_known_types.py:91
  /build/source/lark_oapi/ws/pb/google/protobuf/internal/well_known_types.py:91: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    _EPOCH_DATETIME_NAIVE = datetime.datetime.utcfromtimestamp(0)

lark_oapi/channel/tests/test_reliability_regressions.py::test_invalid_credentials_error_has_not_connected_code
  /nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/stash.py:108: RuntimeWarning: coroutine &#x27;Client._disconnect&#x27; was never awaited
    del self._storage[key]
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lark_oapi/channel/tests/test_client_lifecycle.py::test_stop_during_pre_ws_start_prevents_late_ws_creation - assert not True
================== 1 failed, 657 passed, 2 warnings in 13.60s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-154&#x27; coro=&lt;AsyncMockMixin._execute_mock_call() running at /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/unittest/mock.py:2344&gt; wait_for=&lt;Future finished result=True&gt; cb=[_chain_future.&lt;locals&gt;._call_set_state() at /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/asyncio/futures.py:400]&gt;</pre>
