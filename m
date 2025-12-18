From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ical: 12.1.1 -> 12.1.2
Date: Thu, 18 Dec 2025 21:10:49 +0000
Message-ID: <471561.c3672235058@nixpkgs.nixlore.dev>
In-Reply-To: <471561@nixpkgs.nixlore.dev>
References: <471561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471561#issuecomment-3672235058
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471561`
Commit: `865f1145dc15a2112fd66a926d6d263eed4aecb6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.google

  :white_check_mark: 19 packages built:

- home-assistant-component-tests.husqvarna_automower
- home-assistant-component-tests.local_calendar
- home-assistant-component-tests.local_todo
- home-assistant-component-tests.rainbird
- home-assistant-component-tests.remote_calendar
- python312Packages.aioautomower
- python312Packages.aioautomower.dist
- python312Packages.ical
- python312Packages.ical.dist
- python312Packages.pyrainbird
- python312Packages.pyrainbird.dist
- python313Packages.aioautomower
- python313Packages.aioautomower.dist
- python313Packages.gcal-sync
- python313Packages.gcal-sync.dist
- python313Packages.ical
- python313Packages.ical.dist
- python313Packages.pyrainbird
- python313Packages.pyrainbird.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.google
<pre>2025-12-18 21:09:39.584 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded websocket_api from homeassistant.components.websocket_api
2025-12-18 21:09:39.589 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded http from homeassistant.components.http
2025-12-18 21:09:39.596 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2025-12-18 21:09:39.596 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2025-12-18 21:09:39.611 INFO     MainThread homeassistant.setup:setup.py:393 Setting up auth
2025-12-18 21:09:39.616 INFO     MainThread homeassistant.setup:setup.py:393 Setting up websocket_api
2025-12-18 21:09:39.622 INFO     MainThread homeassistant.setup:setup.py:393 Setting up application_credentials
2025-12-18 21:09:39.636 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded google from homeassistant.components.google
2025-12-18 21:09:39.649 INFO     MainThread homeassistant.setup:setup.py:393 Setting up google
2025-12-18 21:09:39.687 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded calendar from homeassistant.components.calendar
2025-12-18 21:09:39.696 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2025-12-18 21:09:39.707 INFO     MainThread homeassistant.components.calendar:entity_platform.py:436 Setting up google.calendar
2025-12-18 21:09:39.733 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new calendar.google entity: calendar.we_are_we_are_a_test_calendar
2025-12-18 21:09:39.795 ERROR    MainThread homeassistant.components.google.coordinator:update_coordinator.py:461 Error fetching We are, we are, a... test calendar data: Error communicating with API: Error connecting to API:
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/google/test_calendar.py::test_future_event - AssertionError: assert {&#x27;friendly_na...ETE_EVENT: 3&gt;} == {&#x27;all_day&#x27;: F...al...
FAILED tests/components/google/test_calendar.py::test_update_error - AssertionError: assert &#x27;unavailable&#x27; == &#x27;off&#x27;
======================== 2 failed, 131 passed in 32.52s ========================</pre>
