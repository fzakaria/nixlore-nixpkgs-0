From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-mbedtls: 2.8.0 -> 2.10.1
Date: Wed, 27 Aug 2025 14:32:38 +0000
Message-ID: <436874.c3228453805@nixpkgs.nixlore.dev>
In-Reply-To: <436874@nixpkgs.nixlore.dev>
References: <436874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436874#issuecomment-3228453805
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436874`
Commit: [`5225bd7eca7efb7509ef051e7ea8449649aabf22`](https://github.com/NixOS/nixpkgs/commit/5225bd7eca7efb7509ef051e7ea8449649aabf22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5225bd7eca7efb7509ef051e7ea8449649aabf22..pull/436874/head))
Merge: [`57add17f332bc51ca1ea2b7b161ddcbedd3164b8`](https://github.com/NixOS/nixpkgs/commit/57add17f332bc51ca1ea2b7b161ddcbedd3164b8)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17269478705

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- ledfx
- ledfx.dist
- python312Packages.python-mbedtls
- python312Packages.python-mbedtls.dist
- python313Packages.python-mbedtls
- python313Packages.python-mbedtls.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- ledfx
- ledfx.dist
- python312Packages.python-mbedtls
- python312Packages.python-mbedtls.dist
- python313Packages.python-mbedtls
- python313Packages.python-mbedtls.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.python-mbedtls
- python312Packages.python-mbedtls.dist
- python313Packages.python-mbedtls
- python313Packages.python-mbedtls.dist

---

Error logs: `x86_64-darwin`

python312Packages.python-mbedtls
<pre>    return dt.datetime.utcnow().replace(microsecond=0)

tests/test_x509.py::TestVerifyCertificateChain::test_verify_chain
tests/test_x509.py::TestVerifyCertificateChain::test_verify_chain
  /nix/build/nix-build-python3.12-python-mbedtls-2.10.1.drv-7116-3451245300/source/tests/test_x509.py:114: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    not_before = dt.datetime.utcnow()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_tls.py::TestProgramsTLS::test_client - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_send_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_send_recv_into - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_sendall_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_connectionless_unavailable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_client - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_send_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom_with_flags - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom_into - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
==== 1426 passed, 151 skipped, 7 xfailed, 27 warnings, 10 errors in 11.76s =====</pre>

python313Packages.python-mbedtls
<pre>    return dt.datetime.utcnow().replace(microsecond=0)

tests/test_x509.py::TestVerifyCertificateChain::test_verify_chain
tests/test_x509.py::TestVerifyCertificateChain::test_verify_chain
  /nix/build/nix-build-python3.13-python-mbedtls-2.10.1.drv-7116-3451245301/source/tests/test_x509.py:114: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    not_before = dt.datetime.utcnow()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_tls.py::TestProgramsTLS::test_client - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_send_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_send_recv_into - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_sendall_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_connectionless_unavailable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_client - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_send_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom_with_flags - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom_into - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
==== 1426 passed, 151 skipped, 7 xfailed, 27 warnings, 10 errors in 11.95s =====</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.python-mbedtls
- python312Packages.python-mbedtls.dist
- python313Packages.python-mbedtls
- python313Packages.python-mbedtls.dist

---

Error logs: `aarch64-darwin`

python312Packages.python-mbedtls
<pre>    return dt.datetime.utcnow().replace(microsecond=0)

tests/test_x509.py::TestVerifyCertificateChain::test_verify_chain
tests/test_x509.py::TestVerifyCertificateChain::test_verify_chain
  /nix/build/nix-build-python3.12-python-mbedtls-2.10.1.drv-5390-27331268/source/tests/test_x509.py:114: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    not_before = dt.datetime.utcnow()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_tls.py::TestProgramsTLS::test_client - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_send_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_send_recv_into - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_sendall_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_connectionless_unavailable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_client - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_send_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom_with_flags - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom_into - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
===== 1426 passed, 151 skipped, 7 xfailed, 27 warnings, 10 errors in 5.92s =====</pre>

python313Packages.python-mbedtls
<pre>    return dt.datetime.utcnow().replace(microsecond=0)

tests/test_x509.py::TestVerifyCertificateChain::test_verify_chain
tests/test_x509.py::TestVerifyCertificateChain::test_verify_chain
  /nix/build/nix-build-python3.13-python-mbedtls-2.10.1.drv-5390-27331269/source/tests/test_x509.py:114: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    not_before = dt.datetime.utcnow()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_tls.py::TestProgramsTLS::test_client - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_send_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_send_recv_into - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_sendall_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsTLS::test_raw_socket_connectionless_unavailable - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_client - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_send_recv - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom_with_flags - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_tls.py::TestProgramsDTLS::test_raw_socket_sendto_recvfrom_into - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
===== 1426 passed, 151 skipped, 7 xfailed, 27 warnings, 10 errors in 6.07s =====</pre>
