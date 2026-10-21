From: "robinheghan" <robinheghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.25.0 -> 3.0.1
Date: Wed, 21 Oct 2026 08:17:09 +0000
Message-ID: <561935.c6311367177@nixpkgs.nixlore.dev>
In-Reply-To: <561935@nixpkgs.nixlore.dev>
References: <561935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561935#issuecomment-6311367177
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561935`
Commit: `0d958f1908c083d53a0efe3a2ad5c44f235b89a8`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- mistral-vibe

---

mistral-vibe
<pre>19.27s call     tests/e2e/test_programmatic_agent_socket.py::test_a_resumed_run_stops_at_its_own_deadline[_look_up_finish_then_look_up_again]@subprocess_cli
11.57s call     tests/e2e/test_programmatic_headless_contract.py::test_time_limit_stops_the_turn_and_its_tool_and_exits_three[_long_tool_call_then_text]@subprocess_cli
9.85s call     tests/e2e/test_programmatic_agent_socket.py::test_a_command_the_server_stops_leaves_no_process_behind[_sleep_in_the_background_then_finish]@subprocess_cli
9.82s call     tests/e2e/test_programmatic_agent_socket.py::test_a_socket_run_exports_what_a_host_run_exports[_read_then_answer]@subprocess_cli
7.57s call     tests/e2e/test_programmatic_agent_socket.py::test_a_new_run_resumes_the_session_over_a_new_connection[_look_up_finish_then_look_up_again]@subprocess_cli
7.33s call     tests/e2e/test_programmatic_agent_socket.py::test_a_skill_left_out_of_the_sandbox_is_a_warning_in_the_export[_answer]@subprocess_cli
7.04s call     tests/e2e/test_programmatic_headless_contract.py::test_stop_signal_stops_the_turn_and_its_tool_and_exits_three[ctrl-c-_long_tool_call_then_text]@subprocess_cli
6.92s call     tests/e2e/test_programmatic_headless_contract.py::test_stop_signal_stops_the_turn_and_its_tool_and_exits_three[sigterm-_long_tool_call_then_text]@subprocess_cli
=========================== short test summary info ============================
FAILED tests/app_server/test_run_channel.py::test_a_malformed_open_frame_names_its_fields_and_never_their_values - assert &#x27;42&#x27; not in &#x27;Traceback (most recent call last):\n  File &quot;/nix/var/nix/builds/nix-16985-422320235/source/vibe/app_server/multiplex.py&quot;, line 162, in serve_multiplexed\n    frame = parse_frame(value)\n  File &quot;/nix/var/nix/builds/nix-16985-422320235/source/vibe/app_server/multiplex.py&quot;, line 72, in parse_frame\n    raise ChannelProtocolError(f&quot;Malformed channel frame: {issues}&quot;) from None\nvibe.app_server.multiplex.ChannelProtocolError: Malformed channel frame: open.config: Input should be a valid dictionary; open.credentials.BAD_KEY: Input should be a valid string; open.apiKey: Extra inputs are not permitted\n&#x27;

  &#x27;42&#x27; is contained here:
    Traceback (most recent call last):
      File &quot;/nix/var/nix/builds/nix-16985-422320235/source/vibe/app_server/multiplex.py&quot;, line 162, in serve_multiplexed
  ?                                       ++
        frame = parse_frame(value)
      File &quot;/nix/var/nix/builds/nix-16985-422320235/source/vibe/app_server/multiplex.py&quot;, line 72, in parse_frame
        raise ChannelProtocolError(f&quot;Malformed channel frame: {issues}&quot;) from None
    vibe.app_server.multiplex.ChannelProtocolError: Malformed channel frame: open.config: Input should be a valid dictionary; open.credentials.BAD_KEY: Input should be a valid string; open.apiKey: Extra inputs are not permitted
===== 1 failed, 9140 passed, 35 skipped, 198 warnings in 313.15s (0:05:13) =====</pre>
