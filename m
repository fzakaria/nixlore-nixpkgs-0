From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.visionpluspython: 1.0.2 -> 1.1.0
Date: Thu, 07 May 2026 15:56:41 +0000
Message-ID: <516150.c4398724614@nixpkgs.nixlore.dev>
In-Reply-To: <516150@nixpkgs.nixlore.dev>
References: <516150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516150#issuecomment-4398724614
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516150`
Commit: [`36e8173ecf9cddd516716685a6150176012bee61`](https://github.com/NixOS/nixpkgs/commit/36e8173ecf9cddd516716685a6150176012bee61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36e8173ecf9cddd516716685a6150176012bee61..pull/516150/head))
Merge: [`f0b83b5fcad62273a254924c09af646b60732b2d`](https://github.com/NixOS/nixpkgs/commit/f0b83b5fcad62273a254924c09af646b60732b2d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25506784445

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.watts

  :white_check_mark: 4 packages built:

- python313Packages.visionpluspython
- python313Packages.visionpluspython.dist
- python314Packages.visionpluspython
- python314Packages.visionpluspython.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.watts
<pre>            arg=next(iter(kwargs))))
TypeError: got an unexpected keyword argument &#x27;refresh&#x27;
2026-05-07 15:55:29.764 WARNING  MainThread asyncio:base_events.py:2041 Executing &lt;Task pending name=&#x27;Task-1163&#x27; coro=&lt;test_fast_polling() running at /build/source/tests/components/watts/test_switch.py:104&gt; cb=[_run_until_complete_cb() at /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/asyncio/runners.py:109&gt; took 5.000 seconds
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 6 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/watts/test_climate.py::test_fast_polling - AssertionError: assert False
FAILED tests/components/watts/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/watts/test_switch.py::test_fast_polling - AssertionError: assert False
=================== 3 failed, 40 passed, 2 warnings in 5.74s ===================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.watts

  :white_check_mark: 4 packages built:

- python313Packages.visionpluspython
- python313Packages.visionpluspython.dist
- python314Packages.visionpluspython
- python314Packages.visionpluspython.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-components.watts
<pre>            arg=next(iter(kwargs))))
TypeError: got an unexpected keyword argument &#x27;refresh&#x27;
2026-05-07 15:54:32.987 WARNING  MainThread asyncio:base_events.py:2041 Executing &lt;Task pending name=&#x27;Task-1163&#x27; coro=&lt;test_fast_polling() running at /build/source/tests/components/watts/test_switch.py:104&gt; cb=[_run_until_complete_cb() at /nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib/python3.14/asyncio/runners.py:109&gt; took 5.000 seconds
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 6 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/watts/test_climate.py::test_fast_polling - AssertionError: assert False
FAILED tests/components/watts/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/watts/test_switch.py::test_fast_polling - AssertionError: assert False
=================== 3 failed, 40 passed, 2 warnings in 4.82s ===================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.visionpluspython
- python313Packages.visionpluspython.dist
- python314Packages.visionpluspython
- python314Packages.visionpluspython.dist
