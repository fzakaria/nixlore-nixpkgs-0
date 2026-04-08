From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.reactivex: support python 3.14
Date: Wed, 08 Apr 2026 18:48:55 +0000
Message-ID: <508007.c4208740696@nixpkgs.nixlore.dev>
In-Reply-To: <508007@nixpkgs.nixlore.dev>
References: <508007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508007#issuecomment-4208740696
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508007`
Commit: `87b629d03f95d56c127954028e31a5f96fbff7a1`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python314Packages.powerapi
- python314Packages.powerapi.dist
- tests.home-assistant-component-tests.influxdb

  :white_check_mark: 22 packages built:

- garmin-grafana
- garmin-grafana.dist
- gwe
- influxdb2-provision
- python313Packages.influxdb-client
- python313Packages.influxdb-client.dist
- python313Packages.influxdb3-python
- python313Packages.influxdb3-python.dist
- python313Packages.mqtt2influxdb
- python313Packages.mqtt2influxdb.dist
- python313Packages.powerapi
- python313Packages.powerapi.dist
- python313Packages.reactivex
- python313Packages.reactivex.dist
- python314Packages.influxdb-client
- python314Packages.influxdb-client.dist
- python314Packages.influxdb3-python
- python314Packages.influxdb3-python.dist
- python314Packages.mqtt2influxdb
- python314Packages.mqtt2influxdb.dist
- python314Packages.reactivex
- python314Packages.reactivex.dist

---

Error logs: `x86_64-linux`

python314Packages.powerapi
<pre>ERROR tests/unit/processor/pre/k8s/test_actor.py::TestK8sProcessor::test_if_actor_behaviour_raise_low_exception_the_actor_must_answer_to_ping_message - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/processor/pre/k8s/test_actor.py::TestK8sProcessor::test_if_actor_behaviour_raise_fatal_exception_the_actor_must_be_killed - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/processor/pre/k8s/test_actor.py::TestK8sProcessor::test_starting_actor_with_a_no_StartMessage_does_no_change_initialized - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/processor/pre/k8s/test_actor.py::TestK8sProcessor::test_send_hwpc_report_with_non_k8s_target - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_new_actor_is_alive[content0-50-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_PoisonPillMessage_set_actor_alive_to_False[content0-50-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_StartMessage_answer_OkMessage[content0-50-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_StartMessage_to_already_started_actor_answer_ErrorMessage[content0-50-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_if_actor_behaviour_raise_low_exception_the_actor_must_stay_alive[content0-50-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_if_actor_behaviour_raise_low_exception_the_actor_must_answer_to_ping_message[content0-50-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_if_actor_behaviour_raise_fatal_exception_the_actor_must_be_killed[content0-50-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_starting_actor_with_a_no_StartMessage_does_no_change_initialized[content0-50-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_one_report_to_pusher_with_0_sized_buffer_make_it_save_the_report[content0-0-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_one_report_to_pusher_with_1_sized_buffer_make_it_not_save_the_report[content0-1-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_two_report_to_pusher_with_1_sized_buffer_make_it_save_the_reports_in_one_call[content0-1-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_one_report_to_pusher_with_0_delay_make_it_save_the_reports[content0-50-0] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_two_report_to_pusher_with_2_seconds_delay_make_it_not_save_the_reports[content0-50-2000] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_two_report__with_two_second_between_messages_to_pusher_with_2_seconds_delay_make_it_save_the_report[content0-50-2000] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
ERROR tests/unit/pusher/test_pusher_actor.py::TestPusher::test_send_two_report_in_wrong_time_order_to_a_pusher_make_it_save_them_in_good_order[content0-1-100] - TypeError: cannot pickle &#x27;weakref.ReferenceType&#x27; object
=================== 4 failed, 306 passed, 32 errors in 7.96s ===================</pre>

tests.home-assistant-component-tests.influxdb
<pre>2026-04-08 18:47:45.449 DEBUG    SyncWorker_1 homeassistant.components.influxdb.sensor:sensor.py:282 Rendering query: Template&lt;template=(query) renders=0&gt;.
2026-04-08 18:47:45.449 DEBUG    SyncWorker_1 homeassistant.components.influxdb.sensor:sensor.py:291 Running query: from(bucket:&quot;Home Assistant&quot;) |&gt; range(start: -15m, stop: now()) |&gt; query |&gt; limit(n: 1).
2026-04-08 18:47:45.449 WARNING  SyncWorker_1 homeassistant.components.influxdb.sensor:sensor.py:301 Query returned no results, sensor state set to UNKNOWN: from(bucket:&quot;Home Assistant&quot;) |&gt; range(start: -15m, stop: now()) |&gt; query |&gt; limit(n: 1).
2026-04-08 18:47:45.450 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.influxdb entity: sensor.test
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/influxdb/test_sensor.py::test_state_matches_first_query_result_for_multiple_return[1-config_ext0-queries0-_set_query_mock_v1-_make_v1_resultset] - assert 2 == 1
FAILED tests/components/influxdb/test_sensor.py::test_state_matches_first_query_result_for_multiple_return[2-config_ext1-queries1-_set_query_mock_v2-_make_v2_resultset] - assert 2 == 1
FAILED tests/components/influxdb/test_sensor.py::test_state_for_no_results[1-config_ext0-queries0-_set_query_mock_v1] - assert 2 == 1
FAILED tests/components/influxdb/test_sensor.py::test_state_for_no_results[2-config_ext1-queries1-_set_query_mock_v2] - assert 2 == 1
================== 4 failed, 140 passed, 2 warnings in 6.58s ===================</pre>
