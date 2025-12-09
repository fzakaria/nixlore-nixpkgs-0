From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.granian: 2.5.6 -> 2.5.7
Date: Tue, 09 Dec 2025 16:54:36 +0000
Message-ID: <461624.c3633266505@nixpkgs.nixlore.dev>
In-Reply-To: <461624@nixpkgs.nixlore.dev>
References: <461624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461624#issuecomment-3633266505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461624`
Commit: `eb2c440e1d580b5ac5562aabe0aad7e5df57d0c0`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- granian (python313Packages.granian)
- granian.dist (python313Packages.granian.dist)
- paperless-ngx
- paperless-ngx.dist
- python312Packages.granian
- python312Packages.granian.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist

---

Error logs: `x86_64-linux`

granian
<pre>E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: certificate has expired (_ssl.c:1032)

/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/ssl.py:951: SSLCertVerificationError
----------------------------- Captured stdout call -----------------------------
[INFO] Starting granian (main PID: 2380)
[INFO] Listening at: https://127.0.0.1:58037
[INFO] Spawning worker-1 with PID: 2381
[INFO] Started worker-1
[INFO] Started worker-1 runtime-1
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: &quot;tls handshake eof&quot; }, peer_addr: 127.0.0.1:36132 }
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: &quot;tls handshake eof&quot; }, peer_addr: 127.0.0.1:36142 }
[INFO] Shutting down granian
[INFO] Stopping worker-1
[INFO] Stopping worker-1 runtime-1
=========================== short test summary info ============================
FAILED tests/test_https.py::test_asgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_asgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_rsgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_rsgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
============= 4 failed, 106 passed, 4 skipped in 156.89s (0:02:36) =============</pre>

python312Packages.granian
<pre>E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: certificate has expired (_ssl.c:1010)

/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/ssl.py:916: SSLCertVerificationError
----------------------------- Captured stdout call -----------------------------
[INFO] Starting granian (main PID: 2380)
[INFO] Listening at: https://127.0.0.1:46711
[INFO] Spawning worker-1 with PID: 2381
[INFO] Started worker-1
[INFO] Started worker-1 runtime-1
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: &quot;tls handshake eof&quot; }, peer_addr: 127.0.0.1:59348 }
[INFO] TCP handshake failed with error: TlsAcceptError { error: Custom { kind: UnexpectedEof, error: &quot;tls handshake eof&quot; }, peer_addr: 127.0.0.1:59356 }
[INFO] Shutting down granian
[INFO] Stopping worker-1
[INFO] Stopping worker-1 runtime-1
=========================== short test summary info ============================
FAILED tests/test_https.py::test_asgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_asgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_rsgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_rsgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
============= 4 failed, 106 passed, 4 skipped in 159.49s (0:02:39) =============</pre>
