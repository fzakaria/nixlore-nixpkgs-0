From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytak: init at 7.3.10, python3Packages.aiscot: init at 7.1.3, python3Packages.aircot: init at 4.0.2, python3Packages.adsbcot: init at 9.0.1
Date: Thu, 28 May 2026 21:12:35 +0000
Message-ID: <525346.c4568327003@nixpkgs.nixlore.dev>
In-Reply-To: <525346@nixpkgs.nixlore.dev>
References: <525346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525346#issuecomment-4568327003
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525346`
Commit: [`cb93f772f2605c4c5e349001f45e858baed9d829`](https://github.com/NixOS/nixpkgs/commit/cb93f772f2605c4c5e349001f45e858baed9d829) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb93f772f2605c4c5e349001f45e858baed9d829..pull/525346/head))
Merge: [`79da64b2e31cde5d5313677d5a0b1b54c4475a89`](https://github.com/NixOS/nixpkgs/commit/79da64b2e31cde5d5313677d5a0b1b54c4475a89)

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/26602311081

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.adsbcot
- python313Packages.aircot
- python313Packages.aiscot
- python313Packages.pytak
- python314Packages.adsbcot
- python314Packages.aircot
- python314Packages.aiscot
- python314Packages.pytak

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.adsbcot
- python313Packages.aircot
- python313Packages.aiscot
- python313Packages.pytak
- python314Packages.adsbcot
- python314Packages.aircot
- python314Packages.aiscot
- python314Packages.pytak

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.adsbcot
- python313Packages.aiscot
- python313Packages.pytak
- python314Packages.adsbcot
- python314Packages.aiscot
- python314Packages.pytak

  :white_check_mark: 2 packages built:

- python313Packages.aircot
- python314Packages.aircot

---

python313Packages.pytak
<pre>tests/test_pref_packages.py::test_load_cert
tests/test_pref_packages.py::test_load_convert_cert
tests/test_pref_packages.py::test_read_read_pref_package
  /nix/store/76j4lgq716df93vk1pin9nkl809plxvn-python3.13-pytak-7.3.10/lib/python3.13/site-packages/pytak/crypto_functions.py:78: CryptographyDeprecationWarning: Parsed a serial number which wasn&#x27;t positive (i.e., it was negative or zero), which is disallowed by RFC 5280. Loading this certificate will cause an exception in a future release of cryptography.
    res = pkcs12.load_key_and_certificates(p12_data, str.encode(cert_pass))

tests/test_xml_fix.py::test_real_xml
  /nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/python.py:170: PytestReturnNotNoneWarning: Test functions should return None, but tests/test_xml_fix.py::test_real_xml returned &lt;class &#x27;bool&#x27;&gt;.
  Did you mean to use `assert` instead of `return`?
  See https://docs.pytest.org/en/stable/how-to/assert.html#return-not-none for more information.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_client_functions.py::test_protocol_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_txworker_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_rxworker_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_protocol_factory_udp_broadcast - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_protocol_factory_tcp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=========== 5 failed, 138 passed, 3 deselected, 6 warnings in 7.50s ============</pre>

python314Packages.pytak
<pre>tests/test_pref_packages.py::test_load_cert
tests/test_pref_packages.py::test_load_convert_cert
tests/test_pref_packages.py::test_read_read_pref_package
  /nix/store/56big4544pyg53zaqajzsgkwgx5yzv55-python3.14-pytak-7.3.10/lib/python3.14/site-packages/pytak/crypto_functions.py:78: CryptographyDeprecationWarning: Parsed a serial number which wasn&#x27;t positive (i.e., it was negative or zero), which is disallowed by RFC 5280. Loading this certificate will cause an exception in a future release of cryptography.
    res = pkcs12.load_key_and_certificates(p12_data, str.encode(cert_pass))

tests/test_xml_fix.py::test_real_xml
  /nix/store/fayywa065ir7ml3wl08lmqkfqsqs7dga-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/python.py:170: PytestReturnNotNoneWarning: Test functions should return None, but tests/test_xml_fix.py::test_real_xml returned &lt;class &#x27;bool&#x27;&gt;.
  Did you mean to use `assert` instead of `return`?
  See https://docs.pytest.org/en/stable/how-to/assert.html#return-not-none for more information.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_client_functions.py::test_protocol_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_txworker_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_rxworker_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_protocol_factory_udp_broadcast - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_protocol_factory_tcp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=========== 5 failed, 138 passed, 3 deselected, 6 warnings in 5.30s ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.adsbcot
- python313Packages.aiscot
- python313Packages.pytak
- python314Packages.adsbcot
- python314Packages.aiscot
- python314Packages.pytak

  :white_check_mark: 2 packages built:

- python313Packages.aircot
- python314Packages.aircot

---

python313Packages.pytak
<pre>tests/test_pref_packages.py::test_load_cert
tests/test_pref_packages.py::test_load_convert_cert
tests/test_pref_packages.py::test_read_read_pref_package
  /nix/store/mgjvvpy27znjzzp13382wz0rh70ck0wm-python3.13-pytak-7.3.10/lib/python3.13/site-packages/pytak/crypto_functions.py:78: CryptographyDeprecationWarning: Parsed a serial number which wasn&#x27;t positive (i.e., it was negative or zero), which is disallowed by RFC 5280. Loading this certificate will cause an exception in a future release of cryptography.
    res = pkcs12.load_key_and_certificates(p12_data, str.encode(cert_pass))

tests/test_xml_fix.py::test_real_xml
  /nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/python.py:170: PytestReturnNotNoneWarning: Test functions should return None, but tests/test_xml_fix.py::test_real_xml returned &lt;class &#x27;bool&#x27;&gt;.
  Did you mean to use `assert` instead of `return`?
  See https://docs.pytest.org/en/stable/how-to/assert.html#return-not-none for more information.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_client_functions.py::test_protocol_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_txworker_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_rxworker_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_protocol_factory_udp_broadcast - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_protocol_factory_tcp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=========== 5 failed, 138 passed, 3 deselected, 6 warnings in 4.16s ============</pre>

python314Packages.pytak
<pre>tests/test_pref_packages.py::test_load_cert
tests/test_pref_packages.py::test_load_convert_cert
tests/test_pref_packages.py::test_read_read_pref_package
  /nix/store/s9q4k2fbjm2i7wzi3p13m4q41ldlq7by-python3.14-pytak-7.3.10/lib/python3.14/site-packages/pytak/crypto_functions.py:78: CryptographyDeprecationWarning: Parsed a serial number which wasn&#x27;t positive (i.e., it was negative or zero), which is disallowed by RFC 5280. Loading this certificate will cause an exception in a future release of cryptography.
    res = pkcs12.load_key_and_certificates(p12_data, str.encode(cert_pass))

tests/test_xml_fix.py::test_real_xml
  /nix/store/pv733r6pfddbax0d9gqw22m925cvr0jb-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/python.py:170: PytestReturnNotNoneWarning: Test functions should return None, but tests/test_xml_fix.py::test_real_xml returned &lt;class &#x27;bool&#x27;&gt;.
  Did you mean to use `assert` instead of `return`?
  See https://docs.pytest.org/en/stable/how-to/assert.html#return-not-none for more information.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_client_functions.py::test_protocol_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_txworker_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_rxworker_factory_udp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_protocol_factory_udp_broadcast - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_client_functions.py::test_protocol_factory_tcp - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=========== 5 failed, 138 passed, 3 deselected, 6 warnings in 2.40s ============</pre>
