From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hdate: 1.2.1 -> 1.2.2
Date: Tue, 08 Sep 2026 08:50:49 +0000
Message-ID: <561196.c5582094370@nixpkgs.nixlore.dev>
In-Reply-To: <561196@nixpkgs.nixlore.dev>
References: <561196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561196#issuecomment-5582094370
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561196`
Commit: `987456605b80aba0940dec316fde16a9676d60a4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.jewish_calendar

  :white_check_mark: 2 packages built:

- python313Packages.hdate
- python314Packages.hdate

---

tests.home-assistant-components.jewish_calendar
<pre>------------------------------ Captured log setup ------------------------------
2024-03-25 12:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:796 Loaded jewish_calendar from homeassistant.components.jewish_calendar
2024-03-25 12:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up jewish_calendar
2024-03-25 12:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:796 Loaded calendar from homeassistant.components.calendar
2024-03-25 12:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:796 Loaded http from homeassistant.components.http
2024-03-25 12:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2024-03-25 12:00:00.000 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2024-03-25 12:00:00.000 INFO     MainThread homeassistant.components.http.config:config.py:274 Using stable HTTP config
2024-03-25 12:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2024-03-25 12:00:00.000 INFO     MainThread homeassistant.components.calendar:entity_platform.py:484 Setting up jewish_calendar.calendar
2024-03-25 12:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new calendar.jewish_calendar entity: calendar.jewish_calendar_daily_events
2024-03-25 12:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new calendar.jewish_calendar entity: calendar.jewish_calendar_learning_schedule
2024-03-25 12:00:00.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new calendar.jewish_calendar entity: calendar.jewish_calendar_yearly_events
--------------------------- snapshot report summary ----------------------------
3 snapshots failed. 23 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/jewish_calendar/test_calendar.py::test_weekly_portion_on_simchat_torah_israel[Jerusalem] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/jewish_calendar/test_calendar.py::test_weekly_portion_on_simchat_torah_diaspora[New York] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/jewish_calendar/test_calendar.py::test_holiday[Jerusalem] - AssertionError: assert [+ received] == [- snapshot]
======================== 3 failed, 122 passed in 8.12s =========================</pre>
