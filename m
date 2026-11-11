From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crates-tui, vimPlugins.vim-clap, vimPlugins.kenjutu-nvim: fix build with system libraries
Date: Wed, 11 Nov 2026 17:31:27 +0000
Message-ID: <586736.c6802752734@nixpkgs.nixlore.dev>
In-Reply-To: <586736@nixpkgs.nixlore.dev>
References: <586736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586736#issuecomment-6802752734
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586736`
Commit: `4d6a1d525e3719b374ed6d2b1f03ce7a53c9febc`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- python314Packages.lancedb
- python313Packages.lancedb
- crewai
- python314Packages.crewai
- python313Packages.crewai

  ✅ 3 packages built:

- crates-tui
- vimPlugins.vim-clap
- vimPlugins.kenjutu-nvim

---
### `aarch64-linux`

  ❌ 5 packages failed to build:

- python313Packages.lancedb
- python314Packages.lancedb
- python313Packages.crewai
- python314Packages.crewai
- crewai

  ✅ 2 packages built:

- vimPlugins.vim-clap
- vimPlugins.kenjutu-nvim

---
### `aarch64-darwin`

  ✅ 5 packages built:

- crates-tui
- vimPlugins.vim-clap
- vimPlugins.kenjutu-nvim
- python313Packages.lancedb
- python314Packages.lancedb

---

python314Packages.lancedb
<pre>python/tests/test_table.py::test_sync_optimize
  /build/source/python/python/tests/test_table.py:4255: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_sync_optimize_in_async
  /build/source/python/python/tests/test_table.py:4276: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_replace_field_metadata
  /build/source/python/python/tests/test_table.py:4371: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    table.replace_field_metadata(&quot;x&quot;, {&quot;foo&quot;: &quot;bar&quot;})

python/tests/test_table.py::test_replace_field_metadata
  /nix/store/mwn3gaq7v703fg2m5rhkm1nbvn8xk0im-python3.14-lancedb-0.40.0/lib/python3.14/site-packages/lancedb/table.py:4790: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    LOOP.run(self._table.replace_field_metadata(field_name, new_metadata))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_import.py::test_native_extension_does_not_link_openssl - AssertionError: the LanceDB native extension must use rustls instead of lin...
= 1 failed, 1326 passed, 34 skipped, 141 deselected, 214 warnings in 74.96s (0:01:14) =</pre>

python313Packages.lancedb
<pre>python/tests/test_table.py::test_sync_optimize
  /build/source/python/python/tests/test_table.py:4255: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_sync_optimize_in_async
  /build/source/python/python/tests/test_table.py:4276: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_replace_field_metadata
  /build/source/python/python/tests/test_table.py:4371: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    table.replace_field_metadata(&quot;x&quot;, {&quot;foo&quot;: &quot;bar&quot;})

python/tests/test_table.py::test_replace_field_metadata
  /nix/store/2k6iss59ynvaj0pkcd0x2zcqv5vl2wi3-python3.13-lancedb-0.40.0/lib/python3.13/site-packages/lancedb/table.py:4790: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    LOOP.run(self._table.replace_field_metadata(field_name, new_metadata))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_import.py::test_native_extension_does_not_link_openssl - AssertionError: the LanceDB native extension must use rustls instead of lin...
= 1 failed, 1327 passed, 34 skipped, 140 deselected, 214 warnings in 73.96s (0:01:13) =</pre>

---

python313Packages.lancedb
<pre>python/tests/test_table.py::test_sync_optimize
  /build/source/python/python/tests/test_table.py:4255: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_sync_optimize_in_async
  /build/source/python/python/tests/test_table.py:4276: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_replace_field_metadata
  /build/source/python/python/tests/test_table.py:4371: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    table.replace_field_metadata(&quot;x&quot;, {&quot;foo&quot;: &quot;bar&quot;})

python/tests/test_table.py::test_replace_field_metadata
  /nix/store/bsc67ncdj9612ljxd1jq5l7m7bslikkv-python3.13-lancedb-0.40.0/lib/python3.13/site-packages/lancedb/table.py:4790: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    LOOP.run(self._table.replace_field_metadata(field_name, new_metadata))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_import.py::test_native_extension_does_not_link_openssl - AssertionError: the LanceDB native extension must use rustls instead of lin...
= 1 failed, 1327 passed, 34 skipped, 140 deselected, 214 warnings in 120.06s (0:02:00) =</pre>

python314Packages.lancedb
<pre>python/tests/test_table.py::test_sync_optimize
  /build/source/python/python/tests/test_table.py:4255: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_sync_optimize_in_async
  /build/source/python/python/tests/test_table.py:4276: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_replace_field_metadata
  /build/source/python/python/tests/test_table.py:4371: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    table.replace_field_metadata(&quot;x&quot;, {&quot;foo&quot;: &quot;bar&quot;})

python/tests/test_table.py::test_replace_field_metadata
  /nix/store/8njd05f804lh685gy30b5ys5z59szpa5-python3.14-lancedb-0.40.0/lib/python3.14/site-packages/lancedb/table.py:4790: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    LOOP.run(self._table.replace_field_metadata(field_name, new_metadata))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_import.py::test_native_extension_does_not_link_openssl - AssertionError: the LanceDB native extension must use rustls instead of lin...
= 1 failed, 1326 passed, 34 skipped, 141 deselected, 214 warnings in 84.10s (0:01:24) =</pre>
