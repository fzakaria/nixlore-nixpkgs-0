From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiortc: init at 1.14.0
Date: Mon, 17 Nov 2025 14:19:42 +0000
Message-ID: <460388.c3542086445@nixpkgs.nixlore.dev>
In-Reply-To: <460388@nixpkgs.nixlore.dev>
References: <460388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460388#issuecomment-3542086445
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460388`
Commit: [`24a36b141b5099f6900bede6402cb5e6a66d8e34`](https://github.com/NixOS/nixpkgs/commit/24a36b141b5099f6900bede6402cb5e6a66d8e34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24a36b141b5099f6900bede6402cb5e6a66d8e34..pull/460388/head))
Merge: [`bc721fe36d20024015d7b70916e6e707ae563558`](https://github.com/NixOS/nixpkgs/commit/bc721fe36d20024015d7b70916e6e707ae563558)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19432328699

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.aioice
- python312Packages.aioice.dist
- python312Packages.aiortc
- python312Packages.aiortc.dist
- python312Packages.pylibsrtp
- python312Packages.pylibsrtp.dist
- python313Packages.aioice
- python313Packages.aioice.dist
- python313Packages.aiortc
- python313Packages.aiortc.dist
- python313Packages.pylibsrtp
- python313Packages.pylibsrtp.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.aioice
- python312Packages.aioice.dist
- python312Packages.aiortc
- python312Packages.aiortc.dist
- python312Packages.pylibsrtp
- python312Packages.pylibsrtp.dist
- python313Packages.aioice
- python313Packages.aioice.dist
- python313Packages.aiortc
- python313Packages.aiortc.dist
- python313Packages.pylibsrtp
- python313Packages.pylibsrtp.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.aiortc
- python312Packages.aiortc.dist
- python313Packages.aiortc
- python313Packages.aiortc.dist

  :white_check_mark: 8 packages built:

- python312Packages.aioice
- python312Packages.aioice.dist
- python312Packages.pylibsrtp
- python312Packages.pylibsrtp.dist
- python313Packages.aioice
- python313Packages.aioice.dist
- python313Packages.pylibsrtp
- python313Packages.pylibsrtp.dist

---

Error logs: `x86_64-darwin`

python312Packages.aiortc
<pre>                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 1234): [errno 1] operation not permitted

/nix/store/y8z1v4rppi8z436xr3jlpyv8izba0yp5-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1584: PermissionError
=============================== warnings summary ===============================
tests/test_rtcdtlstransport.py: 20 warnings
tests/test_rtcrtpreceiver.py: 24 warnings
tests/test_rtcrtpsender.py: 34 warnings
tests/test_rtcsctptransport.py: 86 warnings
  /nix/store/fwngqngi0zvvqf2n0nsyxz3kiz2z7h72-python3.12-aiortc-1.14.0/lib/python3.12/site-packages/aiortc/rtcdtlstransport.py:206: DeprecationWarning: Attempting to mutate a Context after a Connection was created. In the future, this will raise an exception
    ctx.set_tlsext_use_srtp(b&quot;:&quot;.join(x.openssl_profile for x in srtp_profiles))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_contrib_signaling.py::SignalingTest::test_tcp_socket - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/test_contrib_signaling.py::SignalingTest::test_tcp_socket_abrupt_disconnect - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
=========== 2 failed, 370 passed, 164 warnings in 140.07s (0:02:20) ============</pre>

python313Packages.aiortc
<pre>                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 1234): [errno 1] operation not permitted

/nix/store/a8qf8fapk2k3b5v26fic1h5h6h88vjhq-python3-3.13.9/lib/python3.13/asyncio/base_events.py:1630: PermissionError
=============================== warnings summary ===============================
tests/test_rtcdtlstransport.py: 20 warnings
tests/test_rtcrtpreceiver.py: 24 warnings
tests/test_rtcrtpsender.py: 34 warnings
tests/test_rtcsctptransport.py: 86 warnings
  /nix/store/7xmqbkqkg5pfh09w8p424narkpbayyq3-python3.13-aiortc-1.14.0/lib/python3.13/site-packages/aiortc/rtcdtlstransport.py:206: DeprecationWarning: Attempting to mutate a Context after a Connection was created. In the future, this will raise an exception
    ctx.set_tlsext_use_srtp(b&quot;:&quot;.join(x.openssl_profile for x in srtp_profiles))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_contrib_signaling.py::SignalingTest::test_tcp_socket - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/test_contrib_signaling.py::SignalingTest::test_tcp_socket_abrupt_disconnect - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
=========== 2 failed, 370 passed, 164 warnings in 132.12s (0:02:12) ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.aiortc
- python312Packages.aiortc.dist
- python313Packages.aiortc
- python313Packages.aiortc.dist

  :white_check_mark: 8 packages built:

- python312Packages.aioice
- python312Packages.aioice.dist
- python312Packages.pylibsrtp
- python312Packages.pylibsrtp.dist
- python313Packages.aioice
- python313Packages.aioice.dist
- python313Packages.pylibsrtp
- python313Packages.pylibsrtp.dist

---

Error logs: `aarch64-darwin`

python312Packages.aiortc
<pre>                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 1234): [errno 1] operation not permitted

/nix/store/9m8pfvyz8v5nxck085b1mix0rcpnrm4s-python3-3.12.12/lib/python3.12/asyncio/base_events.py:1584: PermissionError
=============================== warnings summary ===============================
tests/test_rtcdtlstransport.py: 20 warnings
tests/test_rtcrtpreceiver.py: 24 warnings
tests/test_rtcrtpsender.py: 34 warnings
tests/test_rtcsctptransport.py: 86 warnings
  /nix/store/28f7nq31fbpp8r1xiwcn3g6la2z02hn5-python3.12-aiortc-1.14.0/lib/python3.12/site-packages/aiortc/rtcdtlstransport.py:206: DeprecationWarning: Attempting to mutate a Context after a Connection was created. In the future, this will raise an exception
    ctx.set_tlsext_use_srtp(b&quot;:&quot;.join(x.openssl_profile for x in srtp_profiles))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_contrib_signaling.py::SignalingTest::test_tcp_socket - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/test_contrib_signaling.py::SignalingTest::test_tcp_socket_abrupt_disconnect - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
============ 2 failed, 370 passed, 164 warnings in 98.02s (0:01:38) ============</pre>

python313Packages.aiortc
<pre>                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 1234): [errno 1] operation not permitted

/nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/lib/python3.13/asyncio/base_events.py:1630: PermissionError
=============================== warnings summary ===============================
tests/test_rtcdtlstransport.py: 20 warnings
tests/test_rtcrtpreceiver.py: 24 warnings
tests/test_rtcrtpsender.py: 34 warnings
tests/test_rtcsctptransport.py: 86 warnings
  /nix/store/hhmpl355y87fxfp2qzy812xhhji71dyd-python3.13-aiortc-1.14.0/lib/python3.13/site-packages/aiortc/rtcdtlstransport.py:206: DeprecationWarning: Attempting to mutate a Context after a Connection was created. In the future, this will raise an exception
    ctx.set_tlsext_use_srtp(b&quot;:&quot;.join(x.openssl_profile for x in srtp_profiles))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_contrib_signaling.py::SignalingTest::test_tcp_socket - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/test_contrib_signaling.py::SignalingTest::test_tcp_socket_abrupt_disconnect - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
============ 2 failed, 370 passed, 164 warnings in 93.73s (0:01:33) ============</pre>
