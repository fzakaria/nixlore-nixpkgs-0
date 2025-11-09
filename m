From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyroaring: 1.0.2 -> 1.0.3
Date: Sun, 09 Nov 2025 21:39:12 +0000
Message-ID: <450330.c3508860794@nixpkgs.nixlore.dev>
In-Reply-To: <450330@nixpkgs.nixlore.dev>
References: <450330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450330#issuecomment-3508860794
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450330`
Commit: [`a6d2b377972be6d92183c19b43b11ecc1d06f8a8`](https://github.com/NixOS/nixpkgs/commit/a6d2b377972be6d92183c19b43b11ecc1d06f8a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6d2b377972be6d92183c19b43b11ecc1d06f8a8..pull/450330/head))
Merge: [`33e8623cf8def1cde5d96f7189285da2be5ebc5d`](https://github.com/NixOS/nixpkgs/commit/33e8623cf8def1cde5d96f7189285da2be5ebc5d)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/19214702882

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- buildstream
- buildstream.dist

  :white_check_mark: 8 packages built:

- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist
- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

---

Error logs: `x86_64-linux`

buildstream
<pre>FAILED tests/frontend/completions.py::test_argument_element[project-bst build com-2-expected1-None] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst show -2-expected2-files] - AssertionError: assert [] == [&#x27;compose-all...&#x27;target.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst build com-2-expected3-files] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst --directory ../ show -4-expected4-files] - AssertionError: assert [] == [&#x27;compose-all...&#x27;target.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst --directory ../ build com-4-expected5-files] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst --directory ../ artifact checkout t -5-expected6-files] - AssertionError: assert [] == [&#x27;target.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst --directory ../ artifact checkout --directory -6-expected7-files] - AssertionError: assert [] == [&#x27;bin-files/&#x27;, &#x27;dev-files/&#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst show -2-expected8-None] - AssertionError: assert [] == [&#x27;compose-all...ev.bst &#x27;, ...]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst build com-2-expected9-None] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst show -2-expected10-files] - AssertionError: assert [] == [&#x27;compose-all...ev.bst &#x27;, ...]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst build com-2-expected11-files] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ show -4-expected12-files] - AssertionError: assert [] == [&#x27;compose-all...ev.bst &#x27;, ...]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ show f-4-expected13-files] - AssertionError: assert [] == [&#x27;files/&#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ show files/-4-expected14-files] - AssertionError: assert [] == [&#x27;files/bin-f...s/dev-files/&#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ build com-4-expected15-files] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ artifact checkout t -5-expected16-files] - AssertionError: assert [] == [&#x27;target.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ artifact checkout --directory -6-expected17-files] - AssertionError: assert [] == [&#x27;bin-files/&#x27;, &#x27;dev-files/&#x27;]
FAILED tests/frontend/completions.py::test_argument_element[sub-folders-bst show base-2-expected18-None] - AssertionError: assert [] == [&#x27;base/wanted.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[sub-folders-bst show base/-2-expected19-None] - AssertionError: assert [] == [&#x27;base/wanted.bst &#x27;]
= 50 failed, 1387 passed, 237 skipped, 32 xfailed, 3933 warnings in 277.19s (0:04:37) =</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- buildstream
- buildstream.dist

  :white_check_mark: 8 packages built:

- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist
- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

---

Error logs: `aarch64-linux`

buildstream
<pre>FAILED tests/frontend/completions.py::test_argument_element[project-bst build com-2-expected1-None] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst show -2-expected2-files] - AssertionError: assert [] == [&#x27;compose-all...&#x27;target.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst build com-2-expected3-files] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst --directory ../ show -4-expected4-files] - AssertionError: assert [] == [&#x27;compose-all...&#x27;target.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst --directory ../ build com-4-expected5-files] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst --directory ../ artifact checkout t -5-expected6-files] - AssertionError: assert [] == [&#x27;target.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[project-bst --directory ../ artifact checkout --directory -6-expected7-files] - AssertionError: assert [] == [&#x27;bin-files/&#x27;, &#x27;dev-files/&#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst show -2-expected8-None] - AssertionError: assert [] == [&#x27;compose-all...ev.bst &#x27;, ...]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst build com-2-expected9-None] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst show -2-expected10-files] - AssertionError: assert [] == [&#x27;compose-all...ev.bst &#x27;, ...]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst build com-2-expected11-files] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ show -4-expected12-files] - AssertionError: assert [] == [&#x27;compose-all...ev.bst &#x27;, ...]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ show f-4-expected13-files] - AssertionError: assert [] == [&#x27;files/&#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ show files/-4-expected14-files] - AssertionError: assert [] == [&#x27;files/bin-f...s/dev-files/&#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ build com-4-expected15-files] - AssertionError: assert [] == [&#x27;compose-all...ude-bin.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ artifact checkout t -5-expected16-files] - AssertionError: assert [] == [&#x27;target.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[no-element-path-bst --directory ../ artifact checkout --directory -6-expected17-files] - AssertionError: assert [] == [&#x27;bin-files/&#x27;, &#x27;dev-files/&#x27;]
FAILED tests/frontend/completions.py::test_argument_element[sub-folders-bst show base-2-expected18-None] - AssertionError: assert [] == [&#x27;base/wanted.bst &#x27;]
FAILED tests/frontend/completions.py::test_argument_element[sub-folders-bst show base/-2-expected19-None] - AssertionError: assert [] == [&#x27;base/wanted.bst &#x27;]
= 50 failed, 1386 passed, 238 skipped, 32 xfailed, 3933 warnings in 246.55s (0:04:06) =</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist

  :white_check_mark: 6 packages built:

- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

---

Error logs: `aarch64-darwin`

python312Packages.pyiceberg
<pre>ERROR tests/catalog/test_glue.py::test_drop_namespace - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_drop_non_empty_namespace - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_drop_namespace_that_contains_non_iceberg_tables - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_drop_non_exist_namespace - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_non_exist_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_update_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_empty_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_default_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_update_namespace_properties_overlap_update_removal - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_table_update_schema - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_table_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_append_table_snapshot_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_overwrite_table_snapshot_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_create_table_transaction[1] - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_create_table_transaction[2] - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_table_exists - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_register_table_with_given_location - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_glue_endpoint_override - OSError: [Errno 48] Address already in use
========= 2890 passed, 4 skipped, 102 deselected, 80 errors in 28.86s ==========</pre>
