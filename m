From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] symengine: modernize; fix downstream build with cmake v4
Date: Wed, 01 Oct 2025 23:34:11 +0000
Message-ID: <447644.c3358513605@nixpkgs.nixlore.dev>
In-Reply-To: <447644@nixpkgs.nixlore.dev>
References: <447644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447644#issuecomment-3358513605
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447644`
Commit: [`5870ff2e850dcb10639647c861ab80b4c5d3edd5`](https://github.com/NixOS/nixpkgs/commit/5870ff2e850dcb10639647c861ab80b4c5d3edd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5870ff2e850dcb10639647c861ab80b4c5d3edd5..pull/447644/head))
Merge: [`8e6f976f5c7861a51111cfde61893c2f8bde30ba`](https://github.com/NixOS/nixpkgs/commit/8e6f976f5c7861a51111cfde61893c2f8bde30ba)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/18178262395

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist

  :white_check_mark: 12 packages built:

- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- python312Packages.firedrake-fiat
- python312Packages.firedrake-fiat.dist
- python312Packages.symengine
- python312Packages.symengine.dist
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.symengine
- python313Packages.symengine.dist
- symengine
- symengine.dev

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist

  :white_check_mark: 12 packages built:

- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- python312Packages.firedrake-fiat
- python312Packages.firedrake-fiat.dist
- python312Packages.symengine
- python312Packages.symengine.dist
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.symengine
- python313Packages.symengine.dist
- symengine
- symengine.dev

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.firedrake-fiat
- python312Packages.firedrake-fiat.dist
- python312Packages.symengine
- python312Packages.symengine.dist
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.symengine
- python313Packages.symengine.dist

  :white_check_mark: 4 packages built:

- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- symengine
- symengine.dev

---

Error logs: `x86_64-darwin`

python312Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/yh2k6aryay5pmacnk98044ikihkbas6m-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/yh2k6aryay5pmacnk98044ikihkbas6m-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-t60rqmm1&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/yh2k6aryay5pmacnk98044ikihkbas6m-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/yh2k6aryay5pmacnk98044ikihkbas6m-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-snaygz_7&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.25s =========================
ERROR: found no collectors for /nix/store/01479sw29p3kq8zf6r666hfayld3bnjv-python3.12-symengine-0.14.1/lib/python3.12/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-13855-837422580/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>

python313Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/blmjz22ir36m4c80nvdcg1k9c4mh11wa-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/blmjz22ir36m4c80nvdcg1k9c4mh11wa-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-8giycqxx&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/blmjz22ir36m4c80nvdcg1k9c4mh11wa-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/blmjz22ir36m4c80nvdcg1k9c4mh11wa-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-n_z8d23f&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.22s =========================
ERROR: found no collectors for /nix/store/av6wx9ph7ss8789qklbpm3ns3ljd8frz-python3.13-symengine-0.14.1/lib/python3.13/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-13855-837422581/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake-fiat
- python312Packages.firedrake-fiat.dist
- python312Packages.firedrake.dist
- python312Packages.symengine
- python312Packages.symengine.dist
- python313Packages.firedrake
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.firedrake.dist
- python313Packages.symengine
- python313Packages.symengine.dist

  :white_check_mark: 4 packages built:

- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- symengine
- symengine.dev

---

Error logs: `aarch64-darwin`

python312Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/3blbsz1zw5llvsgzk7n9ibjwyd4dqqwq-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/3blbsz1zw5llvsgzk7n9ibjwyd4dqqwq-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-zjupyj62&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/3blbsz1zw5llvsgzk7n9ibjwyd4dqqwq-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/3blbsz1zw5llvsgzk7n9ibjwyd4dqqwq-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-bx0dm0wo&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.10s =========================
ERROR: found no collectors for /nix/store/1kiaym2ba3rri6g6iv1g3331h4misziw-python3.12-symengine-0.14.1/lib/python3.12/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-5718-3623427250/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>

python313Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/wi545s8n8fr6wylzs5r5asa168s1ndqq-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/wi545s8n8fr6wylzs5r5asa168s1ndqq-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-e3swschp&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/wi545s8n8fr6wylzs5r5asa168s1ndqq-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/wi545s8n8fr6wylzs5r5asa168s1ndqq-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-48lgb31x&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.08s =========================
ERROR: found no collectors for /nix/store/acb7wfpacbsr1mnmgm6k0grbma0p89xw-python3.13-symengine-0.14.1/lib/python3.13/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-5718-3623427251/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>
