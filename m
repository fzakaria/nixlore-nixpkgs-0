From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.m2crypto: fixup darwin build
Date: Fri, 01 Aug 2025 08:29:45 +0000
Message-ID: <429894.c3143714764@nixpkgs.nixlore.dev>
In-Reply-To: <429894@nixpkgs.nixlore.dev>
References: <429894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429894#issuecomment-3143714764
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429894`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16670211904

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 15 packages built:

- dnsviz
- dnsviz.dist
- hash-slinger
- python312Packages.debianbts
- python312Packages.debianbts.dist
- python312Packages.m2crypto
- python312Packages.m2crypto.dist
- python312Packages.pysimplesoap
- python312Packages.pysimplesoap.dist
- python313Packages.debianbts
- python313Packages.debianbts.dist
- python313Packages.m2crypto
- python313Packages.m2crypto.dist
- python313Packages.pysimplesoap
- python313Packages.pysimplesoap.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 15 packages built:

- dnsviz
- dnsviz.dist
- hash-slinger
- python312Packages.debianbts
- python312Packages.debianbts.dist
- python312Packages.m2crypto
- python312Packages.m2crypto.dist
- python312Packages.pysimplesoap
- python312Packages.pysimplesoap.dist
- python313Packages.debianbts
- python313Packages.debianbts.dist
- python313Packages.m2crypto
- python313Packages.m2crypto.dist
- python313Packages.pysimplesoap
- python313Packages.pysimplesoap.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- dnsviz
- dnsviz.dist
- python312Packages.debianbts
- python312Packages.debianbts.dist
- python312Packages.m2crypto
- python312Packages.m2crypto.dist
- python312Packages.pysimplesoap
- python312Packages.pysimplesoap.dist
- python313Packages.debianbts
- python313Packages.debianbts.dist
- python313Packages.m2crypto
- python313Packages.m2crypto.dist
- python313Packages.pysimplesoap
- python313Packages.pysimplesoap.dist

---

Error logs: `x86_64-darwin`

python312Packages.m2crypto
<pre>FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new_class - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new_function - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_not_callable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_old - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_wrong_callable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth_servernbio - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_nocert_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_leak - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_opener_handlers - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_secure_context - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_secure_context_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_z_urllib2_opener - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2TEChunkedSSLClientTestCase::test_transfer_encoding_chunked - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 46 failed, 243 passed, 9 skipped in 11.44s ==================</pre>

python313Packages.m2crypto
<pre>FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new_class - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new_function - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_not_callable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_old - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_wrong_callable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth_servernbio - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_nocert_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_leak - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_opener_handlers - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_secure_context - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_secure_context_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_z_urllib2_opener - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2TEChunkedSSLClientTestCase::test_transfer_encoding_chunked - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 46 failed, 243 passed, 9 skipped in 7.86s ===================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- dnsviz
- dnsviz.dist
- python312Packages.debianbts
- python312Packages.debianbts.dist
- python312Packages.m2crypto
- python312Packages.m2crypto.dist
- python312Packages.pysimplesoap
- python312Packages.pysimplesoap.dist
- python313Packages.debianbts
- python313Packages.debianbts.dist
- python313Packages.m2crypto
- python313Packages.m2crypto.dist
- python313Packages.pysimplesoap
- python313Packages.pysimplesoap.dist

---

Error logs: `aarch64-darwin`

python312Packages.m2crypto
<pre>FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new_class - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new_function - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_not_callable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_old - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_wrong_callable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth_servernbio - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_nocert_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_leak - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_opener_handlers - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_secure_context - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_secure_context_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_z_urllib2_opener - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2TEChunkedSSLClientTestCase::test_transfer_encoding_chunked - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 46 failed, 243 passed, 9 skipped in 4.14s ===================</pre>

python313Packages.m2crypto
<pre>FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new_class - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_new_function - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_not_callable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_old - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cb_wrong_callable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_cert_mutual_auth_servernbio - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::MiscSSLClientTestCase::test_verify_nocert_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_leak - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_opener_handlers - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_secure_context - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_urllib2_secure_context_fail - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2SSLClientTestCase::test_z_urllib2_opener - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_ssl.py::Urllib2TEChunkedSSLClientTestCase::test_transfer_encoding_chunked - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 46 failed, 243 passed, 9 skipped in 3.53s ===================</pre>
