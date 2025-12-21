From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Sun, 21 Dec 2025 10:49:46 +0000
Message-ID: <471510.c3678683763@nixpkgs.nixlore.dev>
In-Reply-To: <471510@nixpkgs.nixlore.dev>
References: <471510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471510#issuecomment-3678683763
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case I got:
```
FAILED tests/test_https.py::test_asgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_asgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_rsgi_ws_scope[mt] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
FAILED tests/test_https.py::test_rsgi_ws_scope[st] - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
```
