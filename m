From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3.pkgs.pyrate-limiter: 3.9.0 -> 4.0.2
Date: Wed, 04 Mar 2026 09:23:22 +0000
Message-ID: <488256.c3996283651@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256#issuecomment-3996283651
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488256`
Commit: `eda6ef0f69561582ebb571913ca9e104ab5fba46`

---
### `aarch64-darwin`

  :x: 24 packages failed to build:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets.dist (python313Packages.beets.dist)
- cgt-calc
- cgt-calc.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.moddb
- python313Packages.moddb.dist
- python313Packages.psnawp
- python313Packages.psnawp.dist
- python313Packages.pyrate-limiter
- python313Packages.pyrate-limiter.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist
- python313Packages.requests-ratelimiter
- python313Packages.requests-ratelimiter.dist
- redlist
- redlist.dist

  :white_check_mark: 18 packages built:

- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- python313Packages.yfinance
- python313Packages.yfinance.dist
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
- python314Packages.moddb
- python314Packages.moddb.dist
- python314Packages.psnawp
- python314Packages.psnawp.dist
- python314Packages.pyrate-limiter
- python314Packages.pyrate-limiter.dist
- python314Packages.python-roborock
- python314Packages.python-roborock.dist
- python314Packages.requests-ratelimiter
- python314Packages.requests-ratelimiter.dist
- python314Packages.yfinance
- python314Packages.yfinance.dist

---

Error logs: `aarch64-darwin`

python313Packages.pyrate-limiter
<pre>  /nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: retry_outcome

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
10.01s call     tests/test_blocking_timeouts.py::test_sync_decorator_blocks
10.00s call     tests/test_blocking_timeouts.py::test_async_decorator_blocks
5.11s call     tests/test_multi_bucket.py::test_delay_waiter_blocks_until_slot_available[create_mp_bucket]
5.06s call     tests/test_multi_bucket.py::test_delay_waiter_blocks_until_slot_available[create_sqlite_bucket]
5.05s call     tests/test_multi_bucket.py::test_delay_waiter_blocks_until_slot_available[create_in_memory_bucket]
5.05s call     tests/test_multi_bucket.py::test_delay_waiter_blocks_until_slot_available[create_redis_bucket]
5.05s call     tests/test_multi_bucket.py::test_delay_waiter_blocks_until_slot_available[create_async_redis_bucket]
2.11s call     tests/test_multi_bucket.py::test_delay_waiter_blocks_until_slot_available[create_filelocksqlite_bucket]
0.10s call     tests/test_blocking_timeouts.py::test_try_acquire_async_timeout
0.05s call     tests/test_combinedlock.py::test_combined_lock_timeout_when_mp_locked
=========================== short test summary info ============================
FAILED tests/test_multi_bucket.py::test_delay_waiter_blocks_until_slot_available[create_filelocksqlite_bucket] - AssertionError: returned too early, elapsed=1.05s
assert 1.0535759925842285 &gt;= 2
================== 1 failed, 42 passed, 12 warnings in 25.56s ==================</pre>
