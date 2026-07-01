From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-sdk: 3.42.0 -> 3.43.0
Date: Wed, 01 Jul 2026 22:04:57 +0000
Message-ID: <537594.c4860399287@nixpkgs.nixlore.dev>
In-Reply-To: <537594@nixpkgs.nixlore.dev>
References: <537594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537594#issuecomment-4860399287
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537594`
Commit: `1e68b909e4ac21c4338fd10824b9646f646ee490`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.slack-bolt

  :white_check_mark: 5 packages built:

- ntfy
- prowler
- python313Packages.slack-sdk
- python314Packages.slack-sdk
- tests.home-assistant-components.slack

---

python313Packages.slack-bolt
<pre>FAILED tests/scenario_tests_async/test_events_say_stream.py::TestAsyncEventsSayStream::test_say_stream_in_bot_message - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_say_stream.py::TestAsyncEventsSayStream::test_say_stream_in_assistant_thread_started - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_say_stream.py::TestAsyncEventsSayStream::test_say_stream_in_assistant_user_message - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_set_status.py::TestAsyncEventsSetStatus::test_set_status_injected_for_app_mention - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_set_status.py::TestAsyncEventsSetStatus::test_set_status_injected_for_threaded_message - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_set_status.py::TestAsyncEventsSetStatus::test_set_status_in_user_message - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_set_status.py::TestAsyncEventsSetStatus::test_set_status_in_bot_message - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_set_status.py::TestAsyncEventsSetStatus::test_set_status_in_assistant_thread_started - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_set_status.py::TestAsyncEventsSetStatus::test_set_status_in_assistant_user_message - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_app_mention - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_process_before_response - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_middleware_skip - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_simultaneous_requests - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_reaction_added - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_stable_auto_ack - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_self_events - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_self_joined_left_events - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_joined_left_events - ValueError: signing_secret must not be empty.
FAILED tests/scenario_tests_async/test_events_socket_mode.py::TestAsyncEvents::test_uninstallation_and_revokes - ValueError: signing_secret must not be empty.
==== 95 failed, 722 passed, 78 deselected, 83 warnings in 65.30s (0:01:05) =====</pre>
