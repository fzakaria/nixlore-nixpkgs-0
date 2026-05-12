From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiorpcx: fix tests on python 3.14
Date: Tue, 12 May 2026 07:41:32 +0000
Message-ID: <519282.c4428357403@nixpkgs.nixlore.dev>
In-Reply-To: <519282@nixpkgs.nixlore.dev>
References: <519282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519282#issuecomment-4428357403
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519282`
Commit: [`ec002a5c0b00b9a7bd8cf178dea5e96511335f46`](https://github.com/NixOS/nixpkgs/commit/ec002a5c0b00b9a7bd8cf178dea5e96511335f46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec002a5c0b00b9a7bd8cf178dea5e96511335f46..pull/519282/head))
Merge: [`788b9ed07466dae54289a74116b28af31fbd79ae`](https://github.com/NixOS/nixpkgs/commit/788b9ed07466dae54289a74116b28af31fbd79ae)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25719046986

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :x: 1 package failed to build:

- blockstream-electrs

  :white_check_mark: 12 packages built:

- charge-lnd
- charge-lnd.dist
- electrum
- electrum.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.07 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; (11788) panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 5.49s

error: test failed, to rerun pass `--test electrum`</pre>

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :white_check_mark: 12 packages built:

- charge-lnd
- charge-lnd.dist
- electrum
- electrum.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :x: 12 packages failed to build:

- charge-lnd
- charge-lnd.dist
- electrum
- electrum.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---

Error logs: `x86_64-darwin`

python313Packages.aiorpcx
<pre>ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-127.0.0.1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-127.0.0.1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-127.0.0.1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-127.0.0.1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_send_request[False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_basics[False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_is_closing[False] - PermissionError: [Errno 1] Operation not permitted
=========== 3 failed, 572 passed, 6 deselected, 101 errors in 11.61s ===========</pre>

python314Packages.aiorpcx
<pre>ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-127.0.0.1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-127.0.0.1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-127.0.0.1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-127.0.0.1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_send_request[False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_basics[False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_is_closing[False] - PermissionError: [Errno 1] Operation not permitted
=== 3 failed, 572 passed, 6 deselected, 1648 warnings, 101 errors in 12.75s ====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :x: 12 packages failed to build:

- charge-lnd
- charge-lnd.dist
- electrum
- electrum.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---

Error logs: `aarch64-darwin`

python313Packages.aiorpcx
<pre>ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-127.0.0.1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-127.0.0.1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-127.0.0.1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-127.0.0.1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_send_request[False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_basics[False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_is_closing[False] - PermissionError: [Errno 1] Operation not permitted
=========== 3 failed, 572 passed, 6 deselected, 101 errors in 5.74s ============</pre>

python314Packages.aiorpcx
<pre>ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_autodetect_at_host_success[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-127.0.0.1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-127.0.0.1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_good[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-127.0.0.1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-127.0.0.1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-::1-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-::1-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-localhost-None] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_socks.py::TestSOCKSProxy::test_create_connection_resolve_bad[False-localhost-auth1] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_send_request[False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_basics[False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_websocket.py::TestWSTransport::test_is_closing[False] - PermissionError: [Errno 1] Operation not permitted
==== 3 failed, 572 passed, 6 deselected, 1648 warnings, 101 errors in 4.36s ====</pre>
