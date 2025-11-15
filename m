From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ical: fix hash
Date: Sat, 15 Nov 2025 02:53:00 +0000
Message-ID: <461795.c3535460582@nixpkgs.nixlore.dev>
In-Reply-To: <461795@nixpkgs.nixlore.dev>
References: <461795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461795#issuecomment-3535460582
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461795`
Commit: `3ba6e0a8afc16d2ae490e82a78a3794caca6b3cc`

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
<pre>2025-11-15 02:51:34.300 INFO     SyncWorker_0 homeassistant.loader:loader.py:777 Loaded websocket_api from homeassistant.components.websocket_api
2025-11-15 02:51:34.308 INFO     SyncWorker_0 homeassistant.loader:loader.py:777 Loaded http from homeassistant.components.http
2025-11-15 02:51:34.319 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2025-11-15 02:51:34.319 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2025-11-15 02:51:34.336 INFO     MainThread homeassistant.setup:setup.py:393 Setting up auth
2025-11-15 02:51:34.352 INFO     MainThread homeassistant.setup:setup.py:393 Setting up websocket_api
2025-11-15 02:51:34.353 INFO     MainThread homeassistant.setup:setup.py:393 Setting up application_credentials
2025-11-15 02:51:34.363 INFO     SyncWorker_0 homeassistant.loader:loader.py:777 Loaded google from homeassistant.components.google
2025-11-15 02:51:34.379 INFO     MainThread homeassistant.setup:setup.py:393 Setting up google
2025-11-15 02:51:34.406 INFO     SyncWorker_0 homeassistant.loader:loader.py:777 Loaded calendar from homeassistant.components.calendar
2025-11-15 02:51:34.415 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2025-11-15 02:51:34.421 INFO     MainThread homeassistant.components.calendar:entity_platform.py:436 Setting up google.calendar
2025-11-15 02:51:34.425 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new calendar.google entity: calendar.we_are_we_are_a_test_calendar
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/google/test_calendar.py::test_missing_summary - AssertionError: assert {&#x27;friendly_na...ETE_EVENT: 3&gt;} == {&#x27;all_day&#x27;: F...al...
FAILED tests/components/google/test_calendar.py::test_all_day_event_without_duration - AssertionError: assert {&#x27;friendly_na...ETE_EVENT: 3&gt;} == {&#x27;all_day&#x27;: T...al...
FAILED tests/components/google/test_calendar.py::test_working_location_ignored[default-Test All Day Event] - AssertionError: assert None == &#x27;Test All Day Event&#x27;
======================== 3 failed, 130 passed in 50.82s ========================</pre>
