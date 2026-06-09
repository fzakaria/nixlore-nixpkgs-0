From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wassima: 2.1.0 -> 2.1.1
Date: Tue, 09 Jun 2026 07:36:14 +0000
Message-ID: <529750.c4657325513@nixpkgs.nixlore.dev>
In-Reply-To: <529750@nixpkgs.nixlore.dev>
References: <529750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529750#issuecomment-4657325513
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529750`
Commit: [`874f15227e41fd82a50819b05f53934c92470d85`](https://github.com/NixOS/nixpkgs/commit/874f15227e41fd82a50819b05f53934c92470d85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/874f15227e41fd82a50819b05f53934c92470d85..pull/529750/head))
Merge: [`9327ea00409f39ce0396b89df6b0376774c61d42`](https://github.com/NixOS/nixpkgs/commit/9327ea00409f39ce0396b89df6b0376774c61d42)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27190742279

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529750-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y93vq73nn26r17bymz6xd92skkkq1i04-python3.13-wassima-2.1.1 \
  /nix/store/zg19gxl4chjg86vdzzwkx3y2z0rswiv6-python3.13-wassima-2.1.1-dist \
  /nix/store/ilg0cg5akrs610w2764qhji8m99piv85-python3.14-wassima-2.1.1 \
  /nix/store/mz6gi5cn0rxpqvv6pqnhk7x2zniw09hg-python3.14-wassima-2.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529750-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rib4b4ycm239s4ph4kcj3qcfw3cx6dyw-python3.13-wassima-2.1.1 \
  /nix/store/j7pcsszq2hhy2p2h5h3dqg2s3kq4hvww-python3.13-wassima-2.1.1-dist \
  /nix/store/6b5y0pq803ycflrqyfn3mmawj26j1w9s-python3.14-wassima-2.1.1 \
  /nix/store/x14k898rqhc3gj6va8m1whn4jpj0k8p2-python3.14-wassima-2.1.1-dist
```
---
### `x86_64-darwin` (sandbox = false)

  :x: 7 packages failed to build:

- calendar-cli
- python313Packages.caldav
- python313Packages.caldav_2
- python313Packages.niquests
- python314Packages.caldav
- python314Packages.caldav_2
- python314Packages.niquests

  :white_check_mark: 2 packages built:

- python313Packages.wassima
- python314Packages.wassima

---

python313Packages.niquests
<pre>            if isinstance(e.reason, _ProxyError):
                raise ProxyError(e, request=request)

            if isinstance(e.reason, _SSLError):
                # This branch is for urllib3 v1.22 and later.
&gt;               raise SSLError(e, request=request)
E               niquests.exceptions.SSLError: AsyncHTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;, port=443): Max retries exceeded with url: /sse (Caused by SSLError(SSLCertVerificationError(1, &#x27;[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1032)&#x27;)))

/nix/store/s80s7157fzq9qxihkbgjli7zlanw2kiw-python3.13-niquests-3.19.0/lib/python3.13/site-packages/niquests/adapters.py:2045: SSLError
=========================== short test summary info ============================
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_ipv4 - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;dns.google&#x27;, port=4...
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_ipv6 - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;dns.google&#x27;, port=4...
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_http3_default - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_not_owned_resolver - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_owned_resolver_must_close - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_owned_resolver_must_recycle - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_ocsp.py::TestOnlineCertificateRevocationProtocol::test_sync_valid_ensure_cached - AssertionError: assert 1 == 2
FAILED tests/test_sse.py::TestLiveSSE::test_sync_sse_basic_example - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;, por...
FAILED tests/test_sse.py::TestLiveSSE::test_async_sse_basic_example - niquests.exceptions.SSLError: AsyncHTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;...
================== 9 failed, 313 passed, 62 skipped in 51.56s ==================</pre>

python314Packages.niquests
<pre>
            if isinstance(e.reason, _ProxyError):
                raise ProxyError(e, request=request)

            if isinstance(e.reason, _SSLError):
                # This branch is for urllib3 v1.22 and later.
&gt;               raise SSLError(e, request=request)
E               niquests.exceptions.SSLError: AsyncHTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;, port=443): Max retries exceeded with url: /sse (Caused by SSLError(SSLCertVerificationError(1, &#x27;[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1081)&#x27;)))

/nix/store/nyzv0j4dkflhq1ynx5k83jwnzj5zj3g6-python3.14-niquests-3.19.0/lib/python3.14/site-packages/niquests/adapters.py:2045: SSLError
=========================== short test summary info ============================
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_ipv4 - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;dns.google&#x27;, port=4...
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_ipv6 - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;dns.google&#x27;, port=4...
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_http3_default - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_not_owned_resolver - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_owned_resolver_must_close - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_owned_resolver_must_recycle - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_sse.py::TestLiveSSE::test_sync_sse_basic_example - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;, por...
FAILED tests/test_sse.py::TestLiveSSE::test_async_sse_basic_example - niquests.exceptions.SSLError: AsyncHTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;...
================== 8 failed, 314 passed, 62 skipped in 49.66s ==================</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 7 packages failed to build:

- calendar-cli
- python313Packages.caldav
- python313Packages.caldav_2
- python313Packages.niquests
- python314Packages.caldav
- python314Packages.caldav_2
- python314Packages.niquests

  :white_check_mark: 2 packages built:

- python313Packages.wassima
- python314Packages.wassima

---

python313Packages.niquests
<pre>            if isinstance(e.reason, _ProxyError):
                raise ProxyError(e, request=request)

            if isinstance(e.reason, _SSLError):
                # This branch is for urllib3 v1.22 and later.
&gt;               raise SSLError(e, request=request)
E               niquests.exceptions.SSLError: AsyncHTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;, port=443): Max retries exceeded with url: /sse (Caused by SSLError(SSLCertVerificationError(1, &#x27;[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1032)&#x27;)))

/nix/store/32ll87b7qcraksk5f9c7cnv2b9j4incx-python3.13-niquests-3.19.0/lib/python3.13/site-packages/niquests/adapters.py:2045: SSLError
=========================== short test summary info ============================
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_ipv4 - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;dns.google&#x27;, port=4...
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_ipv6 - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;dns.google&#x27;, port=4...
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_http3_default - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_not_owned_resolver - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_owned_resolver_must_close - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_owned_resolver_must_recycle - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_ocsp.py::TestOnlineCertificateRevocationProtocol::test_async_valid_ensure_cached - AssertionError: assert 1 == 2
FAILED tests/test_sse.py::TestLiveSSE::test_sync_sse_basic_example - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;, por...
FAILED tests/test_sse.py::TestLiveSSE::test_async_sse_basic_example - niquests.exceptions.SSLError: AsyncHTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;...
================== 9 failed, 313 passed, 62 skipped in 42.17s ==================</pre>

python314Packages.niquests
<pre>
            if isinstance(e.reason, _ProxyError):
                raise ProxyError(e, request=request)

            if isinstance(e.reason, _SSLError):
                # This branch is for urllib3 v1.22 and later.
&gt;               raise SSLError(e, request=request)
E               niquests.exceptions.SSLError: AsyncHTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;, port=443): Max retries exceeded with url: /sse (Caused by SSLError(SSLCertVerificationError(1, &#x27;[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1081)&#x27;)))

/nix/store/b6a507dgmmjkzhllvxk4sf3h6xhpc3r9-python3.14-niquests-3.19.0/lib/python3.14/site-packages/niquests/adapters.py:2045: SSLError
=========================== short test summary info ============================
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_ipv4 - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;dns.google&#x27;, port=4...
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_ipv6 - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;dns.google&#x27;, port=4...
FAILED tests/test_live.py::TestLiveStandardCase::test_ensure_http3_default - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_not_owned_resolver - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_owned_resolver_must_close - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_live.py::TestLiveStandardCase::test_owned_resolver_must_recycle - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;cloudflare-dns.com&#x27;...
FAILED tests/test_sse.py::TestLiveSSE::test_sync_sse_basic_example - niquests.exceptions.SSLError: HTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;, por...
FAILED tests/test_sse.py::TestLiveSSE::test_async_sse_basic_example - niquests.exceptions.SSLError: AsyncHTTPSConnectionPool(host=&#x27;httpbingo.org&#x27;...
================== 8 failed, 314 passed, 62 skipped in 41.87s ==================</pre>
