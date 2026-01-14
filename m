From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.go2rtc-client: 0.3.0 -> 0.4.0
Date: Wed, 14 Jan 2026 13:54:58 +0000
Message-ID: <474207.c3749672623@nixpkgs.nixlore.dev>
In-Reply-To: <474207@nixpkgs.nixlore.dev>
References: <474207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474207#issuecomment-3749672623
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474207`
Commit: `f9090e054d217f57dd9ff65769c3a4b6a989883b`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- home-assistant-component-tests.default_config
- home-assistant-component-tests.go2rtc
- python312Packages.go2rtc-client
- python312Packages.go2rtc-client.dist
- python313Packages.go2rtc-client
- python313Packages.go2rtc-client.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- home-assistant-component-tests.default_config
- home-assistant-component-tests.go2rtc
- python312Packages.go2rtc-client
- python312Packages.go2rtc-client.dist
- python313Packages.go2rtc-client
- python313Packages.go2rtc-client.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python312Packages.go2rtc-client
- python312Packages.go2rtc-client.dist

  :white_check_mark: 2 packages built:

- python313Packages.go2rtc-client
- python313Packages.go2rtc-client.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python312Packages.go2rtc-client
- python312Packages.go2rtc-client.dist

  :white_check_mark: 2 packages built:

- python313Packages.go2rtc-client
- python313Packages.go2rtc-client.dist

---

Error logs: `x86_64-darwin`

python312Packages.go2rtc-client
<pre>ERROR tests/ws/test_client.py::test_connect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_connect_parallel - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_send[message0-{&quot;value&quot;:&quot;test&quot;,&quot;type&quot;:&quot;webrtc/candidate&quot;}] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_send[message1-{&quot;value&quot;:{&quot;sdp&quot;:&quot;test&quot;,&quot;ice_servers&quot;:[],&quot;type&quot;:&quot;offer&quot;},&quot;type&quot;:&quot;webrtc&quot;}] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_send[message2-{&quot;value&quot;:{&quot;sdp&quot;:&quot;test&quot;,&quot;ice_servers&quot;:[{&quot;urls&quot;:[&quot;url&quot;]}],&quot;type&quot;:&quot;offer&quot;},&quot;type&quot;:&quot;webrtc&quot;}] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_send[message3-{&quot;value&quot;:{&quot;sdp&quot;:&quot;test&quot;,&quot;ice_servers&quot;:[{&quot;urls&quot;:[&quot;url1&quot;,&quot;url2&quot;]}],&quot;type&quot;:&quot;offer&quot;},&quot;type&quot;:&quot;webrtc&quot;}] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_receive[{&quot;value&quot;:&quot;test&quot;,&quot;type&quot;:&quot;webrtc/candidate&quot;}-expected0] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_receive[{&quot;value&quot;:{&quot;type&quot;:&quot;answer&quot;, &quot;sdp&quot;:&quot;test&quot;},&quot;type&quot;:&quot;webrtc&quot;}-expected1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_close - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_source_and_destionation_should_raise - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_missing_params_should_raise - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_error_on_connect[exception0] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_error_on_connect[ClientError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_receive_invalid_message - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_subscribe_unsubscribe - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_subscriber_raised - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_unexpected_messages[message0-record0] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_unexpected_messages[message1-record1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_unexpected_messages[message2-record2] - PermissionError: [Errno 1] Operation not permitted
======================== 27 passed, 19 errors in 0.81s =========================</pre>

---

Error logs: `aarch64-darwin`

python312Packages.go2rtc-client
<pre>ERROR tests/ws/test_client.py::test_connect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_connect_parallel - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_send[message0-{&quot;value&quot;:&quot;test&quot;,&quot;type&quot;:&quot;webrtc/candidate&quot;}] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_send[message1-{&quot;value&quot;:{&quot;sdp&quot;:&quot;test&quot;,&quot;ice_servers&quot;:[],&quot;type&quot;:&quot;offer&quot;},&quot;type&quot;:&quot;webrtc&quot;}] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_send[message2-{&quot;value&quot;:{&quot;sdp&quot;:&quot;test&quot;,&quot;ice_servers&quot;:[{&quot;urls&quot;:[&quot;url&quot;]}],&quot;type&quot;:&quot;offer&quot;},&quot;type&quot;:&quot;webrtc&quot;}] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_send[message3-{&quot;value&quot;:{&quot;sdp&quot;:&quot;test&quot;,&quot;ice_servers&quot;:[{&quot;urls&quot;:[&quot;url1&quot;,&quot;url2&quot;]}],&quot;type&quot;:&quot;offer&quot;},&quot;type&quot;:&quot;webrtc&quot;}] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_receive[{&quot;value&quot;:&quot;test&quot;,&quot;type&quot;:&quot;webrtc/candidate&quot;}-expected0] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_receive[{&quot;value&quot;:{&quot;type&quot;:&quot;answer&quot;, &quot;sdp&quot;:&quot;test&quot;},&quot;type&quot;:&quot;webrtc&quot;}-expected1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_close - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_source_and_destionation_should_raise - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_missing_params_should_raise - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_error_on_connect[exception0] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_error_on_connect[ClientError] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_receive_invalid_message - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_subscribe_unsubscribe - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_subscriber_raised - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_unexpected_messages[message0-record0] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_unexpected_messages[message1-record1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/ws/test_client.py::test_unexpected_messages[message2-record2] - PermissionError: [Errno 1] Operation not permitted
======================== 27 passed, 19 errors in 0.43s =========================</pre>
