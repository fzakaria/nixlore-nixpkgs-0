From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.reactivex: support python 3.14
Date: Wed, 08 Apr 2026 21:15:14 +0000
Message-ID: <508007.c4209703998@nixpkgs.nixlore.dev>
In-Reply-To: <508007@nixpkgs.nixlore.dev>
References: <508007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508007#issuecomment-4209703998
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#508007](https://github.com/NixOS/nixpkgs/pull/508007)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508007`
Commit: [`bf3ac6d722ccc7aa8cfa0520ea76b02e7fbda1e6`](https://github.com/NixOS/nixpkgs/commit/bf3ac6d722ccc7aa8cfa0520ea76b02e7fbda1e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf3ac6d722ccc7aa8cfa0520ea76b02e7fbda1e6..pull/508007/head))
Merge: [`99a122045bc1096b63200ec6ae163d3a97965538`](https://github.com/NixOS/nixpkgs/commit/99a122045bc1096b63200ec6ae163d3a97965538)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/24157985653

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.powerapi
- python314Packages.powerapi.dist

  :white_check_mark: 23 packages built:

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
- tests.home-assistant-component-tests.influxdb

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
================== 4 failed, 306 passed, 32 errors in 18.81s ===================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.powerapi
- python314Packages.powerapi.dist

  :white_check_mark: 23 packages built:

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
- tests.home-assistant-component-tests.influxdb

---

Error logs: `aarch64-linux`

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
================== 4 failed, 306 passed, 32 errors in 10.99s ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 13 packages built:

- influxdb2-provision
- python313Packages.influxdb-client
- python313Packages.influxdb-client.dist
- python313Packages.powerapi
- python313Packages.powerapi.dist
- python313Packages.reactivex
- python313Packages.reactivex.dist
- python314Packages.influxdb-client
- python314Packages.influxdb-client.dist
- python314Packages.powerapi
- python314Packages.powerapi.dist
- python314Packages.reactivex
- python314Packages.reactivex.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 17 packages built:

- influxdb2-provision
- python313Packages.influxdb-client
- python313Packages.influxdb-client.dist
- python313Packages.influxdb3-python
- python313Packages.influxdb3-python.dist
- python313Packages.powerapi
- python313Packages.powerapi.dist
- python313Packages.reactivex
- python313Packages.reactivex.dist
- python314Packages.influxdb-client
- python314Packages.influxdb-client.dist
- python314Packages.influxdb3-python
- python314Packages.influxdb3-python.dist
- python314Packages.powerapi
- python314Packages.powerapi.dist
- python314Packages.reactivex
- python314Packages.reactivex.dist
