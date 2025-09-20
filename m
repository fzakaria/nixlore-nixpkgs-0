From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inflate64: 1.0.1 -> 1.0.2
Date: Sat, 20 Sep 2025 17:57:05 +0000
Message-ID: <444718.c3315141100@nixpkgs.nixlore.dev>
In-Reply-To: <444718@nixpkgs.nixlore.dev>
References: <444718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444718#issuecomment-3315141100
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444718`
Commit: [`baa274558e369380ddd0ea81cc903f72ada5999a`](https://github.com/NixOS/nixpkgs/commit/baa274558e369380ddd0ea81cc903f72ada5999a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/baa274558e369380ddd0ea81cc903f72ada5999a..pull/444718/head))
Merge: [`944c2ba9826b4ef7545cc82f809bee18bfd55626`](https://github.com/NixOS/nixpkgs/commit/944c2ba9826b4ef7545cc82f809bee18bfd55626)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17882986120

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- calibre-web
- calibre-web.dist
- py7zr (python313Packages.py7zr)
- py7zr.dist (python313Packages.py7zr.dist)
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.inflate64
- python312Packages.inflate64.dist
- python312Packages.py7zr
- python312Packages.py7zr.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.inflate64
- python313Packages.inflate64.dist

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- calibre-web
- calibre-web.dist
- py7zr (python313Packages.py7zr)
- py7zr.dist (python313Packages.py7zr.dist)
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.inflate64
- python312Packages.inflate64.dist
- python312Packages.py7zr
- python312Packages.py7zr.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.inflate64
- python313Packages.inflate64.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- calibre-web
- calibre-web.dist
- py7zr (python313Packages.py7zr)
- py7zr.dist (python313Packages.py7zr.dist)
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.py7zr
- python312Packages.py7zr.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist

  :white_check_mark: 4 packages built:

- python312Packages.inflate64
- python312Packages.inflate64.dist
- python313Packages.inflate64
- python313Packages.inflate64.dist

---

Error logs: `x86_64-darwin`

py7zr
<pre>
&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/pbmp0z34lw1xm9ydcifaxxbg4wi5xdl1-python3.13-werkzeug-3.1.3/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
nodename nor servname provided, or not known
=============================== warnings summary ===============================
tests/test_stream.py:18
  /nix/build/nix-build-python3.13-py7zr-1.0.0.drv-8112-1908539837/source/tests/test_stream.py:18: PytestCollectionWarning: cannot collect test class &#x27;TestArchiveWriter&#x27; because it has a __init__ constructor (from: tests/test_stream.py)
    class TestArchiveWriter(py7zr.io.Py7zIO):

tests/test_stream.py:44
  /nix/build/nix-build-python3.13-py7zr-1.0.0.drv-8112-1908539837/source/tests/test_stream.py:44: PytestCollectionWarning: cannot collect test class &#x27;TestWriterFactory&#x27; because it has a __init__ constructor (from: tests/test_stream.py)
    class TestWriterFactory(py7zr.io.WriterFactory):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_stream_nwstorage.py::test_extract_stream - SystemExit: 1
============= 334 passed, 8 skipped, 2 warnings, 1 error in 30.74s =============</pre>

python312Packages.py7zr
<pre>
&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/rws3zix7b8fa9j5jd5wxf254zisg1ww1-python3.12-werkzeug-3.1.3/lib/python3.12/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
nodename nor servname provided, or not known
=============================== warnings summary ===============================
tests/test_stream.py:18
  /nix/build/nix-build-python3.12-py7zr-1.0.0.drv-8112-1908539836/source/tests/test_stream.py:18: PytestCollectionWarning: cannot collect test class &#x27;TestArchiveWriter&#x27; because it has a __init__ constructor (from: tests/test_stream.py)
    class TestArchiveWriter(py7zr.io.Py7zIO):

tests/test_stream.py:44
  /nix/build/nix-build-python3.12-py7zr-1.0.0.drv-8112-1908539836/source/tests/test_stream.py:44: PytestCollectionWarning: cannot collect test class &#x27;TestWriterFactory&#x27; because it has a __init__ constructor (from: tests/test_stream.py)
    class TestWriterFactory(py7zr.io.WriterFactory):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_stream_nwstorage.py::test_extract_stream - SystemExit: 1
============= 334 passed, 8 skipped, 2 warnings, 1 error in 31.22s =============</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- calibre-web
- calibre-web.dist
- py7zr (python313Packages.py7zr)
- py7zr.dist (python313Packages.py7zr.dist)
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.py7zr
- python312Packages.py7zr.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist

  :white_check_mark: 4 packages built:

- python312Packages.inflate64
- python312Packages.inflate64.dist
- python313Packages.inflate64
- python313Packages.inflate64.dist

---

Error logs: `aarch64-darwin`

py7zr
<pre>
&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/xk4mqnzjsxz3ycq24l29rp9x9f3l3qhs-python3.13-werkzeug-3.1.3/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
nodename nor servname provided, or not known
=============================== warnings summary ===============================
tests/test_stream.py:18
  /nix/build/nix-build-python3.13-py7zr-1.0.0.drv-16812-4024394777/source/tests/test_stream.py:18: PytestCollectionWarning: cannot collect test class &#x27;TestArchiveWriter&#x27; because it has a __init__ constructor (from: tests/test_stream.py)
    class TestArchiveWriter(py7zr.io.Py7zIO):

tests/test_stream.py:44
  /nix/build/nix-build-python3.13-py7zr-1.0.0.drv-16812-4024394777/source/tests/test_stream.py:44: PytestCollectionWarning: cannot collect test class &#x27;TestWriterFactory&#x27; because it has a __init__ constructor (from: tests/test_stream.py)
    class TestWriterFactory(py7zr.io.WriterFactory):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_stream_nwstorage.py::test_extract_stream - SystemExit: 1
============= 334 passed, 8 skipped, 2 warnings, 1 error in 21.53s =============</pre>

python312Packages.py7zr
<pre>
&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/d5r1rxxq4f5jkycpjq7l10qcg0s8zm23-python3.12-werkzeug-3.1.3/lib/python3.12/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
nodename nor servname provided, or not known
=============================== warnings summary ===============================
tests/test_stream.py:18
  /nix/build/nix-build-python3.12-py7zr-1.0.0.drv-16812-4024394776/source/tests/test_stream.py:18: PytestCollectionWarning: cannot collect test class &#x27;TestArchiveWriter&#x27; because it has a __init__ constructor (from: tests/test_stream.py)
    class TestArchiveWriter(py7zr.io.Py7zIO):

tests/test_stream.py:44
  /nix/build/nix-build-python3.12-py7zr-1.0.0.drv-16812-4024394776/source/tests/test_stream.py:44: PytestCollectionWarning: cannot collect test class &#x27;TestWriterFactory&#x27; because it has a __init__ constructor (from: tests/test_stream.py)
    class TestWriterFactory(py7zr.io.WriterFactory):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_stream_nwstorage.py::test_extract_stream - SystemExit: 1
============= 334 passed, 8 skipped, 2 warnings, 1 error in 21.48s =============</pre>
