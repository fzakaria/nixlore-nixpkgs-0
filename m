From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slixmpp: 1.17.0 -> 1.18.0
Date: Wed, 09 Dec 2026 14:50:25 +0000
Message-ID: <599860.c7554935418@nixpkgs.nixlore.dev>
In-Reply-To: <599860@nixpkgs.nixlore.dev>
References: <599860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599860#issuecomment-7554935418
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599860`
Commit: `b5a05f2f909c4fa8f1f4a6e47be2feccdb24d02b`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python313Packages.aioharmony
- python314Packages.aioharmony
- tests.home-assistant-components.harmony

  ✅ 9 packages built:

- errbot
- poezio
- prometheus-xmpp-alerts
- python313Packages.gekitchen
- python313Packages.slixmpp
- python313Packages.slixmpp-omemo
- python314Packages.gekitchen
- python314Packages.slixmpp
- python314Packages.slixmpp-omemo

---

python313Packages.aioharmony
<pre>FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_stops_when_disconnect_requested_mid_reconnect - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_stops_when_auto_reconnect_cleared_mid_reconnect - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_backoff_sequence - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_stops_before_backoff_when_disconnect_mid_connect - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_stops_at_loop_top_when_disconnect_before_attempt - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_disconnect_sets_disconnect_requested_flag - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_connect_clears_disconnect_requested_on_success - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_listener_message_received_parses_json - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_listener_message_received_falls_back_to_key_value_pairs - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_listener_message_received_handles_empty_payload - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_listener_message_received_handles_errorcode_attrib - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_returns_none_when_connect_fails - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_builds_payload_for_iq_type[query-make_iq_query] - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_builds_payload_for_iq_type[set-make_iq_set] - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_builds_payload_for_iq_type[result-make_iq_result] - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_builds_payload_for_iq_type[get-make_iq_get] - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_error_iq_passes_msgid_as_id_kwarg - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_joins_multiple_params_with_colon - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_callbacks_setter_replaces_callbacks - ValueError: Handler Listener already present!
================== 37 failed, 306 passed, 8 warnings in 4.95s ==================</pre>

python314Packages.aioharmony
<pre>FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_stops_when_disconnect_requested_mid_reconnect - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_stops_when_auto_reconnect_cleared_mid_reconnect - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_backoff_sequence - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_stops_before_backoff_when_disconnect_mid_connect - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_disconnected_handler_stops_at_loop_top_when_disconnect_before_attempt - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_disconnect_sets_disconnect_requested_flag - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_connect_clears_disconnect_requested_on_success - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_listener_message_received_parses_json - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_listener_message_received_falls_back_to_key_value_pairs - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_listener_message_received_handles_empty_payload - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_listener_message_received_handles_errorcode_attrib - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_returns_none_when_connect_fails - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_builds_payload_for_iq_type[query-make_iq_query] - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_builds_payload_for_iq_type[set-make_iq_set] - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_builds_payload_for_iq_type[result-make_iq_result] - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_builds_payload_for_iq_type[get-make_iq_get] - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_error_iq_passes_msgid_as_id_kwarg - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_hub_send_joins_multiple_params_with_colon - ValueError: Handler Listener already present!
FAILED tests/test_hubconnector_xmpp.py::test_callbacks_setter_replaces_callbacks - ValueError: Handler Listener already present!
================= 37 failed, 306 passed, 22 warnings in 5.75s ==================</pre>
