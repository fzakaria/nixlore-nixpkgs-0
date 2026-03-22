From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd_3_{4,5,6}: update
Date: Sun, 22 Mar 2026 14:36:04 +0000
Message-ID: <502215.c4106360436@nixpkgs.nixlore.dev>
In-Reply-To: <502215@nixpkgs.nixlore.dev>
References: <502215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502215#issuecomment-4106360436
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502215`
Commit: `64ed23a321329433db8517efdb61fe4af22be0ad`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-etcd
- python314Packages.python-etcd.dist

  :white_check_mark: 8 packages built:

- etcd (etcd_3_6)
- etcd_3_4
- etcd_3_5
- nixpkgs-manual
- patroni
- patroni.dist
- python313Packages.python-etcd
- python313Packages.python-etcd.dist

---

Error logs: `x86_64-linux`

python314Packages.python-etcd
<pre>
src/etcd/tests/integration/test_ssl.py::TestEncryptedAccess::test_get_set_authenticated
src/etcd/tests/integration/test_ssl.py::TestClientAuthenticatedAccess::test_get_set_unauthenticated
src/etcd/tests/integration/test_ssl.py::TestClientAuthenticatedAccess::test_get_set_unauthenticated
  /build/source/src/etcd/tests/integration/helpers.py:227: DeprecationWarning: X509Extension support in pyOpenSSL is deprecated. You should use the APIs in cryptography.
    crypto.X509Extension(

src/etcd/tests/integration/test_ssl.py::TestEncryptedAccess::test_get_set_authenticated
src/etcd/tests/integration/test_ssl.py::TestClientAuthenticatedAccess::test_get_set_unauthenticated
src/etcd/tests/integration/test_ssl.py::TestClientAuthenticatedAccess::test_get_set_unauthenticated
  /build/source/src/etcd/tests/integration/helpers.py:215: DeprecationWarning: This API is deprecated and will be removed in a future version of pyOpenSSL. You should use pyca/cryptography&#x27;s X.509 APIs instead.
    cert.add_extensions(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/etcd/tests/integration/test_simple.py::TestWatch::test_watch - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestWatch.test_w...
FAILED src/etcd/tests/integration/test_simple.py::TestWatch::test_watch_generator - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestWatch.test_w...
FAILED src/etcd/tests/integration/test_simple.py::TestWatch::test_watch_indexed - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestWatch.test_w...
FAILED src/etcd/tests/integration/test_simple.py::TestWatch::test_watch_indexed_generator - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestWatch.test_w...
====== 4 failed, 143 passed, 1 skipped, 30 warnings in 122.22s (0:02:02) =======</pre>
