From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylamarzocco: 2.2.4 -> 2.2.5
Date: Thu, 21 May 2026 10:19:37 +0000
Message-ID: <522525.c4507159316@nixpkgs.nixlore.dev>
In-Reply-To: <522525@nixpkgs.nixlore.dev>
References: <522525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522525#issuecomment-4507159316
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522525`
Commit: `01d171484854be7d8bb9c6088b10ba4ab007562c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.lamarzocco

  :white_check_mark: 4 packages built:

- python313Packages.pylamarzocco
- python313Packages.pylamarzocco.dist
- python314Packages.pylamarzocco
- python314Packages.pylamarzocco.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.lamarzocco
<pre>2026-05-21 10:19:25.501 INFO     MainThread aiohttp.access:web_log.py:232 127.0.0.1 [21/May/2026:10:19:25 +0000] &quot;GET /api/diagnostics/config_entry/01KS50R4CG35FP0WC1GXDR1433 HTTP/1.1&quot; 200 25248 &quot;-&quot; &quot;Python/3.14 aiohttp/3.13.5&quot;
--------------------------- Captured stderr teardown ---------------------------
WARNING:tests.conftest:Lingering timer after test &lt;TimerHandle when=3891.269743845 BaseHaScanner._async_expire_devices_schedule_next() created at /build/source/homeassistant/components/bluetooth/__init__.py:396&gt;
---------------------------- Captured log teardown -----------------------------
2026-05-21 10:19:25.571 WARNING  MainThread tests.conftest:conftest.py:428 Lingering timer after test &lt;TimerHandle when=3891.269743845 BaseHaScanner._async_expire_devices_schedule_next() created at /build/source/homeassistant/components/bluetooth/__init__.py:396&gt;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 98 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/lamarzocco/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
=================== 1 failed, 93 passed, 2 warnings in 9.95s ===================</pre>
