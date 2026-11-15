From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiowithings: 3.1.6 -> 4.0.1
Date: Sun, 15 Nov 2026 02:39:28 +0000
Message-ID: <588444.c6888059170@nixpkgs.nixlore.dev>
In-Reply-To: <588444@nixpkgs.nixlore.dev>
References: <588444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588444#issuecomment-6888059170
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588444`
Commit: `c640cb21a62108960385282e9c59bbed4d767516`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.withings

  ✅ 2 packages built:

- python313Packages.aiowithings
- python314Packages.aiowithings

---

tests.home-assistant-components.withings
<pre>ERROR tests/components/withings/test_sensor.py::test_all_entities - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_update_failed - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_update_updates_incrementally - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_workout_sensor_keeps_latest_workout_after_webhook_updates - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_update_new_measurement_creates_new_sensor - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_update_new_goals_creates_new_sensor - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_activity_sensors_unknown_next_day - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_activity_sensors_same_result_same_day - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_activity_sensors_created_when_existed - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_activity_sensors_created_when_receive_activity_data - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_activity_sensors_respect_timezone - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_sleep_sensors_created_when_existed - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_sleep_sensors_created_when_receive_sleep_data - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_workout_sensors_created_when_existed - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_workout_sensors_created_when_receive_workout_data - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_warning_if_no_entities_created - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_device_sensors_created_when_device_data_received - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_device_two_config_entries - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
ERROR tests/components/withings/test_sensor.py::test_old_device_removal_only_removes_own_device - AttributeError: type object &#x27;Device&#x27; has no attribute &#x27;from_api&#x27;
========================= 5 passed, 66 errors in 2.70s =========================</pre>
