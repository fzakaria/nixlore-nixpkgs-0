From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pymodbus: 3.11.1 -> 3.11.2
Date: Fri, 26 Sep 2025 22:04:42 +0000
Message-ID: <442189.c3340643218@nixpkgs.nixlore.dev>
In-Reply-To: <442189@nixpkgs.nixlore.dev>
References: <442189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442189#issuecomment-3340643218
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442189`
Commit: [`9ddd3cb2a966ef2b1a378ccbfe0c6f3aaeb8d46b`](https://github.com/NixOS/nixpkgs/commit/9ddd3cb2a966ef2b1a378ccbfe0c6f3aaeb8d46b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ddd3cb2a966ef2b1a378ccbfe0c6f3aaeb8d46b..pull/442189/head))
Merge: [`0f0c9e2bf07b5b8e093e58de468e8b5758bbb661`](https://github.com/NixOS/nixpkgs/commit/0f0c9e2bf07b5b8e093e58de468e8b5758bbb661)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18050170324

---
### `x86_64-linux`

  :white_check_mark: 27 packages built:

- expliot
- expliot.dist
- home-assistant-component-tests.iskra
- home-assistant-component-tests.modbus
- home-assistant-component-tests.smarty
- home-assistant-component-tests.stiebel_eltron
- home-assistant-custom-components.solax_modbus
- python312Packages.pyiskra
- python312Packages.pyiskra.dist
- python312Packages.pymodbus
- python312Packages.pymodbus.dist
- python312Packages.pysmarty2
- python312Packages.pysmarty2.dist
- python312Packages.pystiebeleltron
- python312Packages.pystiebeleltron.dist
- python312Packages.python-dali
- python312Packages.python-dali.dist
- python313Packages.pyiskra
- python313Packages.pyiskra.dist
- python313Packages.pymodbus
- python313Packages.pymodbus.dist
- python313Packages.pysmarty2
- python313Packages.pysmarty2.dist
- python313Packages.pystiebeleltron
- python313Packages.pystiebeleltron.dist
- python313Packages.python-dali
- python313Packages.python-dali.dist

---
### `aarch64-linux`

  :white_check_mark: 27 packages built:

- expliot
- expliot.dist
- home-assistant-component-tests.iskra
- home-assistant-component-tests.modbus
- home-assistant-component-tests.smarty
- home-assistant-component-tests.stiebel_eltron
- home-assistant-custom-components.solax_modbus
- python312Packages.pyiskra
- python312Packages.pyiskra.dist
- python312Packages.pymodbus
- python312Packages.pymodbus.dist
- python312Packages.pysmarty2
- python312Packages.pysmarty2.dist
- python312Packages.pystiebeleltron
- python312Packages.pystiebeleltron.dist
- python312Packages.python-dali
- python312Packages.python-dali.dist
- python313Packages.pyiskra
- python313Packages.pyiskra.dist
- python313Packages.pymodbus
- python313Packages.pymodbus.dist
- python313Packages.pysmarty2
- python313Packages.pysmarty2.dist
- python313Packages.pystiebeleltron
- python313Packages.pystiebeleltron.dist
- python313Packages.python-dali
- python313Packages.python-dali.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- python312Packages.pyiskra
- python312Packages.pyiskra.dist
- python312Packages.pymodbus
- python312Packages.pymodbus.dist
- python312Packages.pysmarty2
- python312Packages.pysmarty2.dist
- python312Packages.pystiebeleltron
- python312Packages.pystiebeleltron.dist
- python312Packages.python-dali
- python312Packages.python-dali.dist
- python313Packages.pyiskra
- python313Packages.pyiskra.dist
- python313Packages.pymodbus
- python313Packages.pymodbus.dist
- python313Packages.pysmarty2
- python313Packages.pysmarty2.dist
- python313Packages.pystiebeleltron
- python313Packages.pystiebeleltron.dist
- python313Packages.python-dali
- python313Packages.python-dali.dist

---

Error logs: `x86_64-darwin`

python312Packages.pymodbus
<pre>FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TCP-localhost] - assert False
FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TLS-localhost] - assert False
FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.UDP-localhost] - assert False
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_start_server - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_serve_forever_twice - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_receive_data - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_roundtrip - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_server_trace_connect_disconnect - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_connection_lost - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_shutdown_connection - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_no_device - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_modbus_error - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_start_tls_server - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tls_server_serve_forever_twice - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_start_udp_server - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_serve_forever_close - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_serve_forever_twice - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_roundtrip - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_exception - RuntimeError: Could not start listen, please check address.
====== 23 failed, 1426 passed, 6 warnings, 16 errors in 69.68s (0:01:09) =======</pre>

python313Packages.pymodbus
<pre>FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TCP-localhost] - assert False
FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TLS-localhost] - assert False
FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.UDP-localhost] - assert False
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_start_server - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_serve_forever_twice - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_receive_data - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_roundtrip - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_server_trace_connect_disconnect - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_connection_lost - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_shutdown_connection - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_no_device - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_modbus_error - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_start_tls_server - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tls_server_serve_forever_twice - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_start_udp_server - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_serve_forever_close - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_serve_forever_twice - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_roundtrip - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_exception - RuntimeError: Could not start listen, please check address.
====== 23 failed, 1426 passed, 5 warnings, 16 errors in 69.57s (0:01:09) =======</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- python312Packages.pyiskra
- python312Packages.pyiskra.dist
- python312Packages.pymodbus
- python312Packages.pymodbus.dist
- python312Packages.pysmarty2
- python312Packages.pysmarty2.dist
- python312Packages.pystiebeleltron
- python312Packages.pystiebeleltron.dist
- python312Packages.python-dali
- python312Packages.python-dali.dist
- python313Packages.pyiskra
- python313Packages.pyiskra.dist
- python313Packages.pymodbus
- python313Packages.pymodbus.dist
- python313Packages.pysmarty2
- python313Packages.pysmarty2.dist
- python313Packages.pystiebeleltron
- python313Packages.pystiebeleltron.dist
- python313Packages.python-dali
- python313Packages.python-dali.dist

---

Error logs: `aarch64-darwin`

python312Packages.pymodbus
<pre>FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TCP-localhost] - assert False
FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TLS-localhost] - assert False
FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.UDP-localhost] - assert False
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_start_server - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_serve_forever_twice - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_receive_data - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_roundtrip - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_server_trace_connect_disconnect - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_connection_lost - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_shutdown_connection - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_no_device - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tcp_server_modbus_error - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_start_tls_server - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_tls_server_serve_forever_twice - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_start_udp_server - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_serve_forever_close - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_serve_forever_twice - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_roundtrip - RuntimeError: Could not start listen, please check address.
ERROR server/test_server_asyncio.py::TestAsyncioServer::test_async_udp_server_exception - RuntimeError: Could not start listen, please check address.
====== 23 failed, 1426 passed, 5 warnings, 16 errors in 62.70s (0:01:02) =======</pre>
