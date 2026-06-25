From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curlMinimal: 8.20.0 -> 8.21.0
Date: Thu, 25 Jun 2026 14:07:53 +0000
Message-ID: <534906.c4800214638@nixpkgs.nixlore.dev>
In-Reply-To: <534906@nixpkgs.nixlore.dev>
References: <534906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534906#issuecomment-4800214638
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534906 --package curl.tests --package curlMinimal.tests --package curlFull.tests --package lix`
Commit: `b891265adaee9e743d8b43c836c78b26ffb0ddce`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- curl.tests.static
- curlFull.tests.pycurl

  :white_check_mark: 29 packages built:

- curl.tests.coeurl
- curl.tests.curlpp
- curl.tests.fetchpatch
- curl.tests.haskell-curl
- curl.tests.nginx-http3.angie
- curl.tests.nginx-http3.nginx
- curl.tests.ocaml-curly
- curl.tests.php-curl
- curl.tests.pkg-config
- curl.tests.pycurl
- curl.tests.withCheck
- curlFull.tests.coeurl
- curlFull.tests.curlpp
- curlFull.tests.fetchpatch
- curlFull.tests.haskell-curl
- curlFull.tests.ocaml-curly
- curlFull.tests.php-curl
- curlFull.tests.pkg-config
- curlFull.tests.withCheck
- curlMinimal.tests.coeurl
- curlMinimal.tests.curlpp
- curlMinimal.tests.fetchpatch
- curlMinimal.tests.haskell-curl
- curlMinimal.tests.ocaml-curly
- curlMinimal.tests.php-curl
- curlMinimal.tests.pkg-config
- curlMinimal.tests.pycurl
- curlMinimal.tests.withCheck
- lix

---

curlFull.tests.pycurl
<pre>ERROR tests/test_websocket.py::test_send_fragsize_equal_to_payload - RuntimeError: ws test server failed to start
ERROR tests/test_websocket.py::test_recv_raises_blocking_io_error_when_no_data - RuntimeError: ws test server failed to start
ERROR tests/test_websocket.py::test_default_mode_autopongs_server_ping - RuntimeError: ws test server failed to start
ERROR tests/test_websocket.py::test_ws_noautopong_disables_automatic_pong - RuntimeError: ws test server failed to start
ERROR tests/test_websocket.py::test_ws_noautopong_allows_manual_pong - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_write_callback_receives_frame[text] - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_write_callback_receives_frame[binary] - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_fragmented_callback_receive - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_close_frame_visible_in_callback - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_raw_mode_callback_receives_wire_bytes - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_write_callback_can_ws_send_reply - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_write_callback_can_ws_close - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_multi_write_callback_receives_frame - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_multi_write_callback_can_ws_send_reply - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_multi_write_callback_can_ws_close - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_write_callback_relaxation_does_not_allow_other_threads[ws_send] - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_write_callback_relaxation_does_not_allow_other_threads[ws_close] - RuntimeError: ws test server failed to start
ERROR tests/test_websocket_callback.py::test_write_callback_ws_recv_still_rejected - RuntimeError: ws test server failed to start
= 701 passed, 13 skipped, 11 deselected, 1 warning, 45 errors in 82.41s (0:01:22) =
successsuccesssuccesssuccesssuccesssuccesssuccesssuccesssuccesspart1part2</pre>
