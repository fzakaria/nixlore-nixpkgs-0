From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 07:34:21 +0000
Message-ID: <471049.c3659204537@nixpkgs.nixlore.dev>
In-Reply-To: <471049@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#issuecomment-3659204537
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471049`
Commit: [`88c020ab547d0dc79303fb55e3916ad5ddbe1693`](https://github.com/NixOS/nixpkgs/commit/88c020ab547d0dc79303fb55e3916ad5ddbe1693) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88c020ab547d0dc79303fb55e3916ad5ddbe1693..pull/471049/head))
Merge: [`efa95dd0104f2fe2aa334496ce2dd905dfee80fb`](https://github.com/NixOS/nixpkgs/commit/efa95dd0104f2fe2aa334496ce2dd905dfee80fb)

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/20259025550

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `x86_64-darwin`

python312Packages.fastcan
<pre>                   ^^^^^^^^^^^
/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/pathlib.py:840: in stat
    return os.stat(self, follow_symlinks=follow_symlinks)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-s7ry3zvj&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-jo3ykqqn&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.18s =========================
ERROR: found no collectors for /nix/store/s9pyy4vd066i56kvhf8z8f6fqmh6iq27-python3.12-fastcan-0.5.0/tests
</pre>

python313Packages.fastcan
<pre>                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/pathlib/_local.py:515: in stat
    return os.stat(self, follow_symlinks=follow_symlinks)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-d8cda0wb&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-2k2mxwik&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.15s =========================
ERROR: found no collectors for /nix/store/0pdpi5yl0ry81b45jhmsz8mw8n6kzqxg-python3.13-fastcan-0.5.0/tests
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `aarch64-darwin`

python312Packages.fastcan
<pre>                   ^^^^^^^^^^^
/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/pathlib.py:840: in stat
    return os.stat(self, follow_symlinks=follow_symlinks)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-0zmlp9xa&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-v5j27e2r&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.06s =========================
ERROR: found no collectors for /nix/store/x1fqfwakf6cgaqd6abwcpzlwm3bxpq5k-python3.12-fastcan-0.5.0/tests
</pre>

python313Packages.fastcan
<pre>                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/pathlib/_local.py:515: in stat
    return os.stat(self, follow_symlinks=follow_symlinks)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-j1nlo57t&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-7ueyxxms&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.06s =========================
ERROR: found no collectors for /nix/store/lgda8sca5jww28jj7lmry4an0qbc7y10-python3.13-fastcan-0.5.0/tests
</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471049`
Commit: [`88c020ab547d0dc79303fb55e3916ad5ddbe1693`](https://github.com/NixOS/nixpkgs/commit/88c020ab547d0dc79303fb55e3916ad5ddbe1693) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88c020ab547d0dc79303fb55e3916ad5ddbe1693..pull/471049/head))
Merge: [`efa95dd0104f2fe2aa334496ce2dd905dfee80fb`](https://github.com/NixOS/nixpkgs/commit/efa95dd0104f2fe2aa334496ce2dd905dfee80fb)

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/20259025550

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `x86_64-darwin`

python312Packages.fastcan
<pre>                   ^^^^^^^^^^^
/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/pathlib.py:840: in stat
    return os.stat(self, follow_symlinks=follow_symlinks)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-v67stu50&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-s2lasuuq&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.15s =========================
ERROR: found no collectors for /nix/store/s9pyy4vd066i56kvhf8z8f6fqmh6iq27-python3.12-fastcan-0.5.0/tests
</pre>

python313Packages.fastcan
<pre>                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/pathlib/_local.py:515: in stat
    return os.stat(self, follow_symlinks=follow_symlinks)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-75w910e0&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-niw3qupo&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.14s =========================
ERROR: found no collectors for /nix/store/0pdpi5yl0ry81b45jhmsz8mw8n6kzqxg-python3.13-fastcan-0.5.0/tests
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `aarch64-darwin`

python312Packages.fastcan
<pre>                   ^^^^^^^^^^^
/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/pathlib.py:840: in stat
    return os.stat(self, follow_symlinks=follow_symlinks)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-0zmlp9xa&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-v5j27e2r&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.06s =========================
ERROR: found no collectors for /nix/store/x1fqfwakf6cgaqd6abwcpzlwm3bxpq5k-python3.12-fastcan-0.5.0/tests
</pre>

python313Packages.fastcan
<pre>                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/pathlib/_local.py:515: in stat
    return os.stat(self, follow_symlinks=follow_symlinks)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-j1nlo57t&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-7ueyxxms&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.06s =========================
ERROR: found no collectors for /nix/store/lgda8sca5jww28jj7lmry4an0qbc7y10-python3.13-fastcan-0.5.0/tests
</pre>
