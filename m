From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyschlage: 2026.9.0 -> 2026.11.2
Date: Thu, 03 Dec 2026 08:55:42 +0000
Message-ID: <596986.c7372934807@nixpkgs.nixlore.dev>
In-Reply-To: <596986@nixpkgs.nixlore.dev>
References: <596986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596986#issuecomment-7372934807
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596986`
Commit: `d8669072d957877793252ed244e0f1ef4d740689`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.schlage

  ✅ 2 packages built:

- python314Packages.pyschlage
- python313Packages.pyschlage

---

tests.home-assistant-components.schlage
<pre>E         Use -v to get more diff

got_translation_states = {&#x27;component.schlage.entity.select.auto_lock_time.state.0&#x27;, &#x27;component.schlage.entity.select.auto_lock_time.state.120&#x27;,...ponent.schlage.entity.select.auto_lock_time.state.30&#x27;, &#x27;component.schlage.entity.select.auto_lock_time.state.300&#x27;, ...}
hass       = &lt;HomeAssistant RUNNING&gt;
prefix     = &#x27;component.schlage.entity.select.auto_lock_time.state.&#x27;
translations = {&#x27;component.schlage.entity.binary_sensor.keypad_disabled.name&#x27;: &#x27;Keypad disabled&#x27;, &#x27;component.schlage.entity.select.au...lect.auto_lock_time.state.0&#x27;: &#x27;Disabled&#x27;, &#x27;component.schlage.entity.select.auto_lock_time.state.120&#x27;: &#x27;2 minutes&#x27;, ...}
want_translation_states = {&#x27;component.schlage.entity.select.auto_lock_time.state.0&#x27;, &#x27;component.schlage.entity.select.auto_lock_time.state.120&#x27;,...ponent.schlage.entity.select.auto_lock_time.state.240&#x27;, &#x27;component.schlage.entity.select.auto_lock_time.state.30&#x27;, ...}

tests/components/schlage/test_select.py:64: AssertionError
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 11 snapshots passed. 1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/schlage/test_lock.py::test_get_codes_service_temporary_schedule - ValueError: TemporarySchedule requires naive lock-local datetimes (tzinfo=N...
FAILED tests/components/schlage/test_lock.py::test_add_code_service_temporary_pin - ValueError: TemporarySchedule requires naive lock-local datetimes (tzinfo=N...
FAILED tests/components/schlage/test_lock.py::test_add_code_service_temporary_pin_non_utc_timezone - ValueError: TemporarySchedule requires naive lock-local datetimes (tzinfo=N...
FAILED tests/components/schlage/test_select.py::test_select_attributes - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/schlage/test_select.py::test_auto_lock_time_translations - AssertionError: assert {&#x27;component.s...tate.30&#x27;, ...} == {&#x27;component.s...at...
========================= 5 failed, 61 passed in 4.73s =========================</pre>
