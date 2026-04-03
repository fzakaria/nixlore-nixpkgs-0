From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.autoskope-client: init at 1.4.1
Date: Fri, 03 Apr 2026 05:24:54 +0000
Message-ID: <505167.c4181950964@nixpkgs.nixlore.dev>
In-Reply-To: <505167@nixpkgs.nixlore.dev>
References: <505167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505167#issuecomment-4181950964
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505167`
Commit: [`ae8884c98e9e1695e047d02e47353b82b6b944ba`](https://github.com/NixOS/nixpkgs/commit/ae8884c98e9e1695e047d02e47353b82b6b944ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae8884c98e9e1695e047d02e47353b82b6b944ba..pull/505167/head))
Merge: [`f4f851e275f78c03bca283c693d61434d1ce5d34`](https://github.com/NixOS/nixpkgs/commit/f4f851e275f78c03bca283c693d61434d1ce5d34)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23934978551

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.autoskope

  :white_check_mark: 4 packages built:

- python313Packages.autoskope-client
- python313Packages.autoskope-client.dist
- python314Packages.autoskope-client
- python314Packages.autoskope-client.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.autoskope
<pre>    raise UnknownStep(
        f&quot;Handler {flow.__class__.__name__} doesn&#x27;t support step {step_id}&quot;
    )
homeassistant.data_entry_flow.UnknownStep: Handler AutoskopeConfigFlow doesn&#x27;t support step reauth
2026-04-03 05:25:08.047 WARNING  MainThread asyncio:base_events.py:2041 Executing &lt;Task pending name=&#x27;Task-216&#x27; coro=&lt;test_reauth_failure() running at /build/source/tests/components/autoskope/test_device_tracker.py:179&gt; cb=[_run_until_complete_cb() at /nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/asyncio/runners.py:109&gt; took 60.000 seconds
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
2 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/autoskope/test_device_tracker.py::test_reauth_failure - homeassistant.data_entry_flow.UnknownStep: Handler AutoskopeConfigFlow does...
=================== 19 passed, 2 warnings, 1 error in 1.93s ====================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.autoskope

  :white_check_mark: 4 packages built:

- python313Packages.autoskope-client
- python313Packages.autoskope-client.dist
- python314Packages.autoskope-client
- python314Packages.autoskope-client.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.autoskope
<pre>    raise UnknownStep(
        f&quot;Handler {flow.__class__.__name__} doesn&#x27;t support step {step_id}&quot;
    )
homeassistant.data_entry_flow.UnknownStep: Handler AutoskopeConfigFlow doesn&#x27;t support step reauth
2026-04-03 05:24:59.835 WARNING  MainThread asyncio:base_events.py:2041 Executing &lt;Task pending name=&#x27;Task-216&#x27; coro=&lt;test_reauth_failure() running at /build/source/tests/components/autoskope/test_device_tracker.py:179&gt; cb=[_run_until_complete_cb() at /nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/python3.14/asyncio/runners.py:109&gt; took 60.000 seconds
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
2 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/autoskope/test_device_tracker.py::test_reauth_failure - homeassistant.data_entry_flow.UnknownStep: Handler AutoskopeConfigFlow does...
=================== 19 passed, 2 warnings, 1 error in 1.64s ====================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.autoskope-client
- python313Packages.autoskope-client.dist
- python314Packages.autoskope-client
- python314Packages.autoskope-client.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.autoskope-client
- python313Packages.autoskope-client.dist
- python314Packages.autoskope-client
- python314Packages.autoskope-client.dist
