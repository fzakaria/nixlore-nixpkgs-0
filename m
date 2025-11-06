From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: patch out segfault from overoptimization on darwin
Date: Thu, 06 Nov 2025 17:45:38 +0000
Message-ID: <459044.c3498590702@nixpkgs.nixlore.dev>
In-Reply-To: <459044@nixpkgs.nixlore.dev>
References: <459044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459044#issuecomment-3498590702
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459044`
Commit: [`d72ac2eb4b57e7afd38a893dc208c128093666a3`](https://github.com/NixOS/nixpkgs/commit/d72ac2eb4b57e7afd38a893dc208c128093666a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d72ac2eb4b57e7afd38a893dc208c128093666a3..pull/459044/head))
Merge: [`a675d8262df7849691f3b3ff49c0d37549349020`](https://github.com/NixOS/nixpkgs/commit/a675d8262df7849691f3b3ff49c0d37549349020)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19142630684

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- blockstream-electrs
- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist

  :white_check_mark: 45 packages built:

- authenticator
- cobang
- gnome-frog
- healthchecks
- home-assistant-component-tests.devolo_home_network
- home-assistant-component-tests.fritz
- home-assistant-component-tests.fritzbox_callmonitor
- home-assistant-component-tests.unifi
- megapixels
- millipixels
- otpclient
- paperless-ngx
- paperless-ngx.dist
- perl538Packages.BarcodeZBar
- perl538Packages.BarcodeZBar.devdoc
- perlPackages.BarcodeZBar (perl540Packages.BarcodeZBar)
- perlPackages.BarcodeZBar.devdoc (perl540Packages.BarcodeZBar.devdoc)
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.python-zbar
- python312Packages.python-zbar.dist
- python312Packages.pyzbar
- python312Packages.pyzbar.dist
- python312Packages.segno
- python312Packages.segno.dist
- python313Packages.aiounifi
- python313Packages.aiounifi.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.python-zbar
- python313Packages.python-zbar.dist
- python313Packages.pyzbar
- python313Packages.pyzbar.dist
- python313Packages.segno
- python313Packages.segno.dist
- qr-backup
- visp
- warp
- wifi-qr
- wifi-qr.man
- zbar
- zbar.dev
- zbar.doc
- zbar.lib
- zbar.man

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist

  :white_check_mark: 45 packages built:

- authenticator
- cobang
- gnome-frog
- healthchecks
- home-assistant-component-tests.devolo_home_network
- home-assistant-component-tests.fritz
- home-assistant-component-tests.fritzbox_callmonitor
- home-assistant-component-tests.unifi
- megapixels
- millipixels
- otpclient
- paperless-ngx
- paperless-ngx.dist
- perl538Packages.BarcodeZBar
- perl538Packages.BarcodeZBar.devdoc
- perlPackages.BarcodeZBar (perl540Packages.BarcodeZBar)
- perlPackages.BarcodeZBar.devdoc (perl540Packages.BarcodeZBar.devdoc)
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.python-zbar
- python312Packages.python-zbar.dist
- python312Packages.pyzbar
- python312Packages.pyzbar.dist
- python312Packages.segno
- python312Packages.segno.dist
- python313Packages.aiounifi
- python313Packages.aiounifi.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.python-zbar
- python313Packages.python-zbar.dist
- python313Packages.pyzbar
- python313Packages.pyzbar.dist
- python313Packages.segno
- python313Packages.segno.dist
- qr-backup
- visp
- warp
- wifi-qr
- wifi-qr.man
- zbar
- zbar.dev
- zbar.doc
- zbar.lib
- zbar.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist

  :x: 2 packages failed to build:

- python313Packages.aiounifi
- python313Packages.aiounifi.dist

  :white_check_mark: 29 packages built:

- healthchecks
- paperless-ngx
- paperless-ngx.dist
- perl538Packages.BarcodeZBar
- perl538Packages.BarcodeZBar.devdoc
- perlPackages.BarcodeZBar (perl540Packages.BarcodeZBar)
- perlPackages.BarcodeZBar.devdoc (perl540Packages.BarcodeZBar.devdoc)
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.python-zbar
- python312Packages.python-zbar.dist
- python312Packages.pyzbar
- python312Packages.pyzbar.dist
- python312Packages.segno
- python312Packages.segno.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.python-zbar
- python313Packages.python-zbar.dist
- python313Packages.pyzbar
- python313Packages.pyzbar.dist
- python313Packages.segno
- python313Packages.segno.dist
- qr-backup
- zbar
- zbar.dev
- zbar.doc
- zbar.lib
- zbar.man

---

Error logs: `x86_64-darwin`

python313Packages.aiounifi
<pre>        if REUSE_ADDRESS:
            # Windows has different semantics for SO_REUSEADDR,
            # so don&#x27;t set it. Ref:
            # https://docs.microsoft.com/en-us/windows/win32/winsock/using-so-reuseaddr-and-so-exclusiveaddruse
            s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
&gt;       s.bind((host, port))
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/6lahms19vbzs4fxlamkml9nr3hf09pg2-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: KqueueSelector
=============================== warnings summary ===============================
tests/test_controller.py::test_websocket
  /nix/build/nix-9029-2755155892/source/tests/test_controller.py:577: DeprecationWarning: ssl.PROTOCOL_TLS is deprecated
    ssl_context = ssl.SSLContext(ssl.PROTOCOL_SSLv23)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_controller.py::test_websocket - PermissionError: [Errno 1] Operation not permitted
=================== 1 failed, 169 passed, 1 warning in 5.53s ===================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist

  :x: 2 packages failed to build:

- python313Packages.aiounifi
- python313Packages.aiounifi.dist

  :white_check_mark: 30 packages built:

- healthchecks
- paperless-ngx
- paperless-ngx.dist
- perl538Packages.BarcodeZBar
- perl538Packages.BarcodeZBar.devdoc
- perlPackages.BarcodeZBar (perl540Packages.BarcodeZBar)
- perlPackages.BarcodeZBar.devdoc (perl540Packages.BarcodeZBar.devdoc)
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.python-zbar
- python312Packages.python-zbar.dist
- python312Packages.pyzbar
- python312Packages.pyzbar.dist
- python312Packages.segno
- python312Packages.segno.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.python-zbar
- python313Packages.python-zbar.dist
- python313Packages.pyzbar
- python313Packages.pyzbar.dist
- python313Packages.segno
- python313Packages.segno.dist
- qr-backup
- visp
- zbar
- zbar.dev
- zbar.doc
- zbar.lib
- zbar.man

---

Error logs: `aarch64-darwin`

python313Packages.aiounifi
<pre>        if REUSE_ADDRESS:
            # Windows has different semantics for SO_REUSEADDR,
            # so don&#x27;t set it. Ref:
            # https://docs.microsoft.com/en-us/windows/win32/winsock/using-so-reuseaddr-and-so-exclusiveaddruse
            s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
&gt;       s.bind((host, port))
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/xa8fi96rxc3ys001x8h8z6iy96a42nkl-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:64 Using selector: KqueueSelector
=============================== warnings summary ===============================
tests/test_controller.py::test_websocket
  /nix/build/nix-6012-3564101153/source/tests/test_controller.py:577: DeprecationWarning: ssl.PROTOCOL_TLS is deprecated
    ssl_context = ssl.SSLContext(ssl.PROTOCOL_SSLv23)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_controller.py::test_websocket - PermissionError: [Errno 1] Operation not permitted
=================== 1 failed, 169 passed, 1 warning in 5.35s ===================</pre>
