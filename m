From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.thriftpy2: apply upstream patch to remove toml dep
Date: Tue, 16 Sep 2025 02:33:14 +0000
Message-ID: <443318.c3294629841@nixpkgs.nixlore.dev>
In-Reply-To: <443318@nixpkgs.nixlore.dev>
References: <443318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443318#issuecomment-3294629841
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443318`
Commit: [`19da87792f417276c7d289200708b4af6fd2c6d6`](https://github.com/NixOS/nixpkgs/commit/19da87792f417276c7d289200708b4af6fd2c6d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19da87792f417276c7d289200708b4af6fd2c6d6..pull/443318/head))
Merge: [`fd9c10f6316a475ebdd76fa0a6aa1b7da6ec4911`](https://github.com/NixOS/nixpkgs/commit/fd9c10f6316a475ebdd76fa0a6aa1b7da6ec4911)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/17752442160

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.flowlogs-reader
- python312Packages.flowlogs-reader.dist
- python312Packages.parquet
- python312Packages.parquet.dist
- python313Packages.flowlogs-reader
- python313Packages.flowlogs-reader.dist
- python313Packages.parquet
- python313Packages.parquet.dist

  :white_check_mark: 4 packages built:

- python312Packages.thriftpy2
- python312Packages.thriftpy2.dist
- python313Packages.thriftpy2
- python313Packages.thriftpy2.dist

---

Error logs: `x86_64-linux`

python312Packages.parquet
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: thriftpy2
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_bson\)\ and\ not\ \(testFromExample\)
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
collecting ...
collected 40 items / 1 error / 3 deselected / 37 selected

==================================== ERRORS ====================================
__________________ ERROR collecting test/test_read_support.py __________________
&#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_files)
=========================== short test summary info ============================
ERROR test/test_read_support.py::TestCompatibility - Failed: &#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 3 deselected, 1 error in 0.20s ========================</pre>

python313Packages.parquet
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: thriftpy2
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_bson\)\ and\ not\ \(testFromExample\)
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
collecting ...
collected 40 items / 1 error / 3 deselected / 37 selected

==================================== ERRORS ====================================
__________________ ERROR collecting test/test_read_support.py __________________
&#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_files)
=========================== short test summary info ============================
ERROR test/test_read_support.py::TestCompatibility - Failed: &#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 3 deselected, 1 error in 0.22s ========================</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.flowlogs-reader
- python312Packages.flowlogs-reader.dist
- python312Packages.parquet
- python312Packages.parquet.dist
- python313Packages.flowlogs-reader
- python313Packages.flowlogs-reader.dist
- python313Packages.parquet
- python313Packages.parquet.dist

  :white_check_mark: 4 packages built:

- python312Packages.thriftpy2
- python312Packages.thriftpy2.dist
- python313Packages.thriftpy2
- python313Packages.thriftpy2.dist

---

Error logs: `aarch64-linux`

python312Packages.parquet
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: thriftpy2
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_bson\)\ and\ not\ \(testFromExample\)
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
collecting ...
collected 40 items / 1 error / 3 deselected / 37 selected

==================================== ERRORS ====================================
__________________ ERROR collecting test/test_read_support.py __________________
&#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_files)
=========================== short test summary info ============================
ERROR test/test_read_support.py::TestCompatibility - Failed: &#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 3 deselected, 1 error in 0.15s ========================</pre>

python313Packages.parquet
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: thriftpy2
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_bson\)\ and\ not\ \(testFromExample\)
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
collecting ...
collected 40 items / 1 error / 3 deselected / 37 selected

==================================== ERRORS ====================================
__________________ ERROR collecting test/test_read_support.py __________________
&#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_files)
=========================== short test summary info ============================
ERROR test/test_read_support.py::TestCompatibility - Failed: &#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 3 deselected, 1 error in 0.16s ========================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.flowlogs-reader
- python312Packages.flowlogs-reader.dist
- python312Packages.parquet
- python312Packages.parquet.dist
- python313Packages.flowlogs-reader
- python313Packages.flowlogs-reader.dist
- python313Packages.parquet
- python313Packages.parquet.dist

  :white_check_mark: 4 packages built:

- python312Packages.thriftpy2
- python312Packages.thriftpy2.dist
- python313Packages.thriftpy2
- python313Packages.thriftpy2.dist

---

Error logs: `x86_64-darwin`

python312Packages.parquet
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: thriftpy2
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_bson\)\ and\ not\ \(testFromExample\)
============================= test session starts ==============================
platform darwin -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /nix/build/nix-build-python3.12-parquet-1.3.1.drv-15363-739808823/source
collecting ...
collecting 4 items
collected 40 items / 1 error / 3 deselected / 37 selected

==================================== ERRORS ====================================
__________________ ERROR collecting test/test_read_support.py __________________
&#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_files)
=========================== short test summary info ============================
ERROR test/test_read_support.py::TestCompatibility - Failed: &#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 3 deselected, 1 error in 1.92s ========================</pre>

python313Packages.parquet
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: thriftpy2
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_bson\)\ and\ not\ \(testFromExample\)
============================= test session starts ==============================
platform darwin -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /nix/build/nix-build-python3.13-parquet-1.3.1.drv-15363-739808824/source
collecting ...
collecting 4 items
collected 40 items / 1 error / 3 deselected / 37 selected

==================================== ERRORS ====================================
__________________ ERROR collecting test/test_read_support.py __________________
&#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_files)
=========================== short test summary info ============================
ERROR test/test_read_support.py::TestCompatibility - Failed: &#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 3 deselected, 1 error in 1.90s ========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.flowlogs-reader
- python312Packages.flowlogs-reader.dist
- python312Packages.parquet
- python312Packages.parquet.dist
- python313Packages.flowlogs-reader
- python313Packages.flowlogs-reader.dist
- python313Packages.parquet
- python313Packages.parquet.dist

  :white_check_mark: 4 packages built:

- python312Packages.thriftpy2
- python312Packages.thriftpy2.dist
- python313Packages.thriftpy2
- python313Packages.thriftpy2.dist

---

Error logs: `aarch64-darwin`

python312Packages.parquet
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: thriftpy2
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_bson\)\ and\ not\ \(testFromExample\)
============================= test session starts ==============================
platform darwin -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /nix/build/nix-build-python3.12-parquet-1.3.1.drv-4636-2167854619/source
collecting ...
collected 40 items / 1 error / 3 deselected / 37 selected

==================================== ERRORS ====================================
__________________ ERROR collecting test/test_read_support.py __________________
&#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_files)
=========================== short test summary info ============================
ERROR test/test_read_support.py::TestCompatibility - Failed: &#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 3 deselected, 1 error in 0.15s ========================</pre>

python313Packages.parquet
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: thriftpy2
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_bson\)\ and\ not\ \(testFromExample\)
============================= test session starts ==============================
platform darwin -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /nix/build/nix-build-python3.13-parquet-1.3.1.drv-4636-2167854618/source
collecting ...
collected 40 items / 1 error / 3 deselected / 37 selected

==================================== ERRORS ====================================
__________________ ERROR collecting test/test_read_support.py __________________
&#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_files)
=========================== short test summary info ============================
ERROR test/test_read_support.py::TestCompatibility - Failed: &#x27;yield&#x27; keyword is allowed in fixtures, but not in tests (test_all_...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 3 deselected, 1 error in 0.15s ========================</pre>
