From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyroaring: 1.0.2 -> 1.0.3
Date: Thu, 16 Oct 2025 01:24:36 +0000
Message-ID: <450330.c3408837834@nixpkgs.nixlore.dev>
In-Reply-To: <450330@nixpkgs.nixlore.dev>
References: <450330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450330#issuecomment-3408837834
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450330`
Commit: [`a021303aec78df794943c2b41ccd3b189ceeac04`](https://github.com/NixOS/nixpkgs/commit/a021303aec78df794943c2b41ccd3b189ceeac04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a021303aec78df794943c2b41ccd3b189ceeac04..pull/450330/head))
Merge: [`00d72235d1b1cfb2509366070cb6a567c5bc8537`](https://github.com/NixOS/nixpkgs/commit/00d72235d1b1cfb2509366070cb6a567c5bc8537)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18546249729

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- buildstream
- buildstream.dist
- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist
- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- buildstream
- buildstream.dist
- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist
- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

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
========= 2890 passed, 4 skipped, 102 deselected, 80 errors in 31.17s ==========</pre>
