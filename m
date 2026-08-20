From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsser: init at 1.9
Date: Thu, 20 Aug 2026 16:39:48 +0000
Message-ID: <554729.c5358893125@nixpkgs.nixlore.dev>
In-Reply-To: <554729@nixpkgs.nixlore.dev>
References: <554729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554729#issuecomment-5358893125
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554729`
Commit: `387b0724f0e99e12e79d4eca2918127e4a29417c`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- xsser

---

xsser
<pre>ERROR tests/test_xsser.py::TestAuth::test_auth_cert_parses - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestAuth::test_basic_auth_gates_access - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestCheckTor::test_check_tor_proxy_parses - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestCheckTor::test_check_tor_runs - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestCemEncoders::test_cem_chain_runs - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestCemEncoders::test_cem_parses - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestMiscellaneous::test_alive_parses - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestMiscellaneous::test_debug_mode - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestMiscellaneous::test_silent_mode - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestMiscellaneous::test_update_parses - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestWafBypassers::test_akamai - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestWafBypassers::test_awswaf - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestWafBypassers::test_cloudflare - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestWafBypassers::test_fortiweb - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestWafBypassers::test_wordfence - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestSpecialInjections::test_dcp - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestSpecialInjections::test_induced - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestSpecialInjections::test_xsa - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_xsser.py::TestSpecialInjections::test_xsr - PermissionError: [Errno 1] Operation not permitted
============================== 78 errors in 1.91s ==============================</pre>
