From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylance: 0.32.0 -> 0.32.1
Date: Thu, 07 Aug 2025 00:20:38 +0000
Message-ID: <431620.c3162008322@nixpkgs.nixlore.dev>
In-Reply-To: <431620@nixpkgs.nixlore.dev>
References: <431620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431620#issuecomment-3162008322
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431620`
Commit: `e01d96c25ac15c406250b73e071d9dcd337d2093`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.lancedb
- python313Packages.lancedb.dist

  :white_check_mark: 6 packages built:

- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python313Packages.pylance
- python313Packages.pylance.dist

---

Error logs: `x86_64-linux`

python313Packages.lancedb
<pre>  Module 'lancedb.fts' was found, but when imported by pytest it raised:
      ImportError('Please install tantivy-py `pip install tantivy` to use the full text search feature.')
  In pytest 9.1 this warning will become an error by default.
  You can fix the underlying problem, or alternatively overwrite this behavior and silence this warning by passing exc_type=ImportError explicitly.
  See https://docs.pytest.org/en/stable/deprecations.html#pytest-importorskip-default-behavior-regarding-importerror
    pytest.importorskip("lancedb.fts")

python/tests/test_table.py::test_hybrid_search_metric_type
  /build/source/python/python/tests/test_table.py:1299: PytestDeprecationWarning:
  Module 'lancedb.fts' was found, but when imported by pytest it raised:
      ImportError('Please install tantivy-py `pip install tantivy` to use the full text search feature.')
  In pytest 9.1 this warning will become an error by default.
  You can fix the underlying problem, or alternatively overwrite this behavior and silence this warning by passing exc_type=ImportError explicitly.
  See https://docs.pytest.org/en/stable/deprecations.html#pytest-importorskip-default-behavior-regarding-importerror
    pytest.importorskip("lancedb.fts")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_query.py::test_distance_range_with_new_rows_async - assert 1 == 0
==== 1 failed, 233 passed, 15 skipped, 38 deselected, 15 warnings in 18.32s ====</pre>
