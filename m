From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalad: 1.3.4 -> 1.4.0
Date: Sun, 12 Apr 2026 01:50:04 +0000
Message-ID: <509111.c4230539072@nixpkgs.nixlore.dev>
In-Reply-To: <509111@nixpkgs.nixlore.dev>
References: <509111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509111#issuecomment-4230539072
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509111`
Commit: `e1f332c3a16f23f029b77a1fe2662c8c53695a96`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist

  :white_check_mark: 4 packages built:

- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- python314Packages.datalad
- python314Packages.datalad.dist

---

Error logs: `x86_64-linux`

python313Packages.datalad-next
<pre>../../nix/store/hvmai1y1mgjbzaw4dw6mkalgm367vxjm-python3.13-datalad-1.4.1/lib/python3.13/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23
  /nix/store/hvmai1y1mgjbzaw4dw6mkalgm367vxjm-python3.13-datalad-1.4.1/lib/python3.13/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3, only_on=[requests.exceptions.HTTPError])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad_next/commands/tests/test_download.py::test_download_basic_auth - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_bearer_token_auth - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_digest_auth - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_explicit_credential - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_auth_after_redirect - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_no_credential_leak_to_http - assert &#x27;401&#x27; in &#x27;HTTPSConnectionPool(host=\&#x27;httpbin.org\&#x27;, port=443): Max r...
FAILED datalad_next/commands/tests/test_download.py::test_download_new_bearer_token - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_new_bearer_token_nosave - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_404 - AssertionError: Got 0 instead of 1 expected results matching
ERROR datalad_next/archive_operations/tests/test_tarfile.py::test_tararchive_basics - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
ERROR datalad_next/archive_operations/tests/test_tarfile.py::test_tararchive_contain - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
ERROR datalad_next/archive_operations/tests/test_tarfile.py::test_tararchive_iterator - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
ERROR datalad_next/archive_operations/tests/test_tarfile.py::test_open - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
= 9 failed, 313 passed, 47 skipped, 38 deselected, 1 warning, 4 errors in 166.02s (0:02:46) =</pre>

python313Packages.heudiconv
<pre>____________ ERROR collecting heudiconv/heuristics/test_reproin.py _____________
import file mismatch:
imported module &#x27;heudiconv.heuristics.test_reproin&#x27; has this __file__ attribute:
  /build/heudiconv-1.3.4/build/lib/heudiconv/heuristics/test_reproin.py
which is not the same as the test file we want to collect:
  /build/heudiconv-1.3.4/heudiconv/heuristics/test_reproin.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
_______________________ ERROR collecting heudiconv/tests _______________________
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:731: in _importconftest
    mod = import_path(
/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/pathlib.py:610: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: (&#x27;heudiconv.tests.conftest&#x27;, &#x27;/build/heudiconv-1.3.4/build/lib/heudiconv/tests/conftest.py&#x27;, PosixPath(&#x27;/build/heudiconv-1.3.4/heudiconv/tests/conftest.py&#x27;))
=========================== short test summary info ============================
ERROR heudiconv/external/tests/test_dlad.py
ERROR heudiconv/heuristics/test_b0dwi_for_fmap.py
ERROR heudiconv/heuristics/test_reproin.py
ERROR heudiconv/tests - _pytest.pathlib.ImportPathMismatchError: (&#x27;heudiconv.tests.conftest&#x27;, &#x27;/bui...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
================== 1 skipped, 2 deselected, 4 errors in 1.17s ==================</pre>

python314Packages.datalad-next
<pre>  /nix/store/xr7p1vj06h26ba45lni07x0cxd0y64la-python3.14-datalad-1.4.1/lib/python3.14/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3, only_on=[requests.exceptions.HTTPError])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad_next/commands/tests/test_download.py::test_download_basic_auth - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_bearer_token_auth - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_digest_auth - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_explicit_credential - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_auth_after_redirect - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_no_credential_leak_to_http - assert &#x27;401&#x27; in &#x27;HTTPSConnectionPool(host=\&#x27;httpbin.org\&#x27;, port=443): Max r...
FAILED datalad_next/commands/tests/test_download.py::test_download_new_bearer_token - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_new_bearer_token_nosave - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
FAILED datalad_next/commands/tests/test_download.py::test_download_404 - AssertionError: Got 0 instead of 1 expected results matching
FAILED datalad_next/patches/tests/test_patched_ria_ora.py::test_push_url - DeprecationWarning: pathlib.PurePath.as_uri() is deprecated and scheduled f...
ERROR datalad_next/archive_operations/tests/test_tarfile.py::test_tararchive_basics - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
ERROR datalad_next/archive_operations/tests/test_tarfile.py::test_tararchive_contain - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
ERROR datalad_next/archive_operations/tests/test_tarfile.py::test_tararchive_iterator - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
ERROR datalad_next/archive_operations/tests/test_tarfile.py::test_open - datalad.support.exceptions.IncompleteResultsError: Command did not complete...
= 10 failed, 312 passed, 47 skipped, 38 deselected, 1 warning, 4 errors in 165.07s (0:02:45) =</pre>

python314Packages.heudiconv
<pre>____________ ERROR collecting heudiconv/heuristics/test_reproin.py _____________
import file mismatch:
imported module &#x27;heudiconv.heuristics.test_reproin&#x27; has this __file__ attribute:
  /build/heudiconv-1.3.4/build/lib/heudiconv/heuristics/test_reproin.py
which is not the same as the test file we want to collect:
  /build/heudiconv-1.3.4/heudiconv/heuristics/test_reproin.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
_______________________ ERROR collecting heudiconv/tests _______________________
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:731: in _importconftest
    mod = import_path(
/nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/pathlib.py:610: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: (&#x27;heudiconv.tests.conftest&#x27;, &#x27;/build/heudiconv-1.3.4/build/lib/heudiconv/tests/conftest.py&#x27;, PosixPath(&#x27;/build/heudiconv-1.3.4/heudiconv/tests/conftest.py&#x27;))
=========================== short test summary info ============================
ERROR heudiconv/external/tests/test_dlad.py
ERROR heudiconv/heuristics/test_b0dwi_for_fmap.py
ERROR heudiconv/heuristics/test_reproin.py
ERROR heudiconv/tests - _pytest.pathlib.ImportPathMismatchError: (&#x27;heudiconv.tests.conftest&#x27;, &#x27;/bui...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
================== 1 skipped, 2 deselected, 4 errors in 1.21s ==================</pre>
