From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hyponcloud: init at 0.9.0
Date: Mon, 23 Mar 2026 02:18:54 +0000
Message-ID: <502299.c4107568053@nixpkgs.nixlore.dev>
In-Reply-To: <502299@nixpkgs.nixlore.dev>
References: <502299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502299#issuecomment-4107568053
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502299`
Commit: [`d39a15189814cdcbb369db7dc183a6920f3a9ee8`](https://github.com/NixOS/nixpkgs/commit/d39a15189814cdcbb369db7dc183a6920f3a9ee8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d39a15189814cdcbb369db7dc183a6920f3a9ee8..pull/502299/head))
Merge: [`f56933c29dc83bf672c72fe9d514eebe0d82558b`](https://github.com/NixOS/nixpkgs/commit/f56933c29dc83bf672c72fe9d514eebe0d82558b)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23418482464

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.hypontech

  :white_check_mark: 4 packages built:

- python313Packages.hyponcloud
- python313Packages.hyponcloud.dist
- python314Packages.hyponcloud
- python314Packages.hyponcloud.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.hypontech
<pre>2026-03-23 02:17:38.651 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new sensor.hypontech entity: sensor.rooftop_power
2026-03-23 02:17:38.652 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new sensor.hypontech entity: sensor.rooftop_lifetime_energy
2026-03-23 02:17:38.653 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new sensor.hypontech entity: sensor.rooftop_today_energy
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 12 snapshots passed. 5 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/hypontech/test_sensor.py::test_sensors - AssertionError: assert [+ received] == [- snapshot]
=================== 1 failed, 16 passed, 2 warnings in 1.28s ===================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.hypontech

  :white_check_mark: 4 packages built:

- python313Packages.hyponcloud
- python313Packages.hyponcloud.dist
- python314Packages.hyponcloud
- python314Packages.hyponcloud.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.hypontech
<pre>2026-03-23 02:17:28.559 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new sensor.hypontech entity: sensor.rooftop_power
2026-03-23 02:17:28.561 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new sensor.hypontech entity: sensor.rooftop_lifetime_energy
2026-03-23 02:17:28.561 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new sensor.hypontech entity: sensor.rooftop_today_energy
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 12 snapshots passed. 5 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/hypontech/test_sensor.py::test_sensors - AssertionError: assert [+ received] == [- snapshot]
=================== 1 failed, 16 passed, 2 warnings in 1.14s ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.hyponcloud
- python313Packages.hyponcloud.dist
- python314Packages.hyponcloud
- python314Packages.hyponcloud.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.hyponcloud
- python313Packages.hyponcloud.dist
- python314Packages.hyponcloud
- python314Packages.hyponcloud.dist
