From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyliebherrhomeapi: init at 0.4.1
Date: Mon, 23 Mar 2026 00:30:38 +0000
Message-ID: <502346.c4107321811@nixpkgs.nixlore.dev>
In-Reply-To: <502346@nixpkgs.nixlore.dev>
References: <502346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502346#issuecomment-4107321811
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502346`
Commit: [`b40406c48b92bad5e5b221886714b4e2cf358200`](https://github.com/NixOS/nixpkgs/commit/b40406c48b92bad5e5b221886714b4e2cf358200) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b40406c48b92bad5e5b221886714b4e2cf358200..pull/502346/head))
Merge: [`d950efca7e018a67ef95e4b97c710a8037bc1b6c`](https://github.com/NixOS/nixpkgs/commit/d950efca7e018a67ef95e4b97c710a8037bc1b6c)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23416181504

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.liebherr

  :white_check_mark: 4 packages built:

- python313Packages.pyliebherrhomeapi
- python313Packages.pyliebherrhomeapi.dist
- python314Packages.pyliebherrhomeapi
- python314Packages.pyliebherrhomeapi.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.liebherr
<pre>2026-03-23 00:27:12.480 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2026-03-23 00:27:12.481 INFO     MainThread homeassistant.components.select:entity_platform.py:440 Setting up liebherr.select
2026-03-23 00:27:12.482 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new select.liebherr entity: select.test_fridge_bottom_zone_icemaker
2026-03-23 00:27:12.484 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new select.liebherr entity: select.test_fridge_top_zone_hydrobreeze
2026-03-23 00:27:12.484 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new select.liebherr entity: select.test_fridge_top_zone_biofresh_plus
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
33 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/liebherr/test_select.py::test_select_current_option_none_mode - dataclasses.FrozenInstanceError: cannot assign to field &#x27;current_mode&#x27;
=================== 1 failed, 57 passed, 2 warnings in 5.50s ===================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.liebherr

  :white_check_mark: 4 packages built:

- python313Packages.pyliebherrhomeapi
- python313Packages.pyliebherrhomeapi.dist
- python314Packages.pyliebherrhomeapi
- python314Packages.pyliebherrhomeapi.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.liebherr
<pre>2026-03-23 00:26:21.614 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2026-03-23 00:26:21.615 INFO     MainThread homeassistant.components.select:entity_platform.py:440 Setting up liebherr.select
2026-03-23 00:26:21.616 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new select.liebherr entity: select.test_fridge_bottom_zone_icemaker
2026-03-23 00:26:21.616 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new select.liebherr entity: select.test_fridge_top_zone_hydrobreeze
2026-03-23 00:26:21.617 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new select.liebherr entity: select.test_fridge_top_zone_biofresh_plus
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
33 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/liebherr/test_select.py::test_select_current_option_none_mode - dataclasses.FrozenInstanceError: cannot assign to field &#x27;current_mode&#x27;
=================== 1 failed, 57 passed, 2 warnings in 4.37s ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyliebherrhomeapi
- python313Packages.pyliebherrhomeapi.dist
- python314Packages.pyliebherrhomeapi
- python314Packages.pyliebherrhomeapi.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyliebherrhomeapi
- python313Packages.pyliebherrhomeapi.dist
- python314Packages.pyliebherrhomeapi
- python314Packages.pyliebherrhomeapi.dist
