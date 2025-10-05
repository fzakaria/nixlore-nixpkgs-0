From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] symengine: modernize; fix downstream build with cmake v4
Date: Sun, 05 Oct 2025 15:31:44 +0000
Message-ID: <447644.c3369134234@nixpkgs.nixlore.dev>
In-Reply-To: <447644@nixpkgs.nixlore.dev>
References: <447644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447644#issuecomment-3369134234
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447644`
Commit: [`8fc576329f9bbe0a04937e31a0f9b5945392fd78`](https://github.com/NixOS/nixpkgs/commit/8fc576329f9bbe0a04937e31a0f9b5945392fd78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fc576329f9bbe0a04937e31a0f9b5945392fd78..pull/447644/head))
Merge: [`dbd0eac75931cbbe4232a685913354169f86dc41`](https://github.com/NixOS/nixpkgs/commit/dbd0eac75931cbbe4232a685913354169f86dc41)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/18260532882

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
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
- symengine
- symengine.dev

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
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
../../../../store/a7prnsp2gnl6nan1yq7bpwcd2sa1yxsv-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/a7prnsp2gnl6nan1yq7bpwcd2sa1yxsv-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-wrqkjwwy&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/a7prnsp2gnl6nan1yq7bpwcd2sa1yxsv-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/a7prnsp2gnl6nan1yq7bpwcd2sa1yxsv-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-ebir55iz&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.15s =========================
ERROR: found no collectors for /nix/store/b1lcjvjppvrr0j247bxfxan87pgp34mz-python3.12-symengine-0.14.1/lib/python3.12/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-87698-749575102/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>

python313Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/g9qh0yxn9bs32l947i8i0mmzwrbsf46r-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/g9qh0yxn9bs32l947i8i0mmzwrbsf46r-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-sbabnfz0&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/g9qh0yxn9bs32l947i8i0mmzwrbsf46r-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/g9qh0yxn9bs32l947i8i0mmzwrbsf46r-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-g2kvimf6&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.14s =========================
ERROR: found no collectors for /nix/store/7qzjlny5wxci2kdagsl9xilbb9hvc2c7-python3.13-symengine-0.14.1/lib/python3.13/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-87698-749575103/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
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
../../../../store/dav1bhl9442d29cwap9xpm22hp8y7mr6-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/dav1bhl9442d29cwap9xpm22hp8y7mr6-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-yudnozu0&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/dav1bhl9442d29cwap9xpm22hp8y7mr6-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/dav1bhl9442d29cwap9xpm22hp8y7mr6-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-uf1mysps&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.10s =========================
ERROR: found no collectors for /nix/store/1wwbsnw3lqr2pwsawjzr5jn7m9sff32n-python3.12-symengine-0.14.1/lib/python3.12/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-10475-4043318594/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>

python313Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/0492adjja997cikjnc8d5qb88msig6wd-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/0492adjja997cikjnc8d5qb88msig6wd-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-sv0tfqf9&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/0492adjja997cikjnc8d5qb88msig6wd-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/0492adjja997cikjnc8d5qb88msig6wd-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-n_mcnpsj&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.08s =========================
ERROR: found no collectors for /nix/store/z543w69n288vjrqqcw4h2l107gnmdliw-python3.13-symengine-0.14.1/lib/python3.13/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-10475-4043318595/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>
