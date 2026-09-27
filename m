From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: fix local bup special remotes with bup 0.34
Date: Sun, 27 Sep 2026 10:50:34 +0000
Message-ID: <566678.c5855186634@nixpkgs.nixlore.dev>
In-Reply-To: <566678@nixpkgs.nixlore.dev>
References: <566678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566678#issuecomment-5855186634
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566678`
Commit: `ae1d7784c109a8ec0617fe03835d8de1dbe244ff`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- datalad-gooey (python314Packages.datalad-gooey)
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad-next

  :white_check_mark: 9 packages built:

- datalad
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- python313Packages.datalad
- python313Packages.git-annex-adapter
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.git-annex-adapter
- python314Packages.heudiconv

---

python313Packages.datalad-next
<pre>It is highly recommended to configure Git before using DataLad. Set both &#x27;user.name&#x27; and &#x27;user.email&#x27; configuration variables.
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=datalad_next/commands/tests/test_download.py --ignore-glob=datalad_next/archive_operations/tests/test_tarfile.py -k not\ \(test_uncurl_addurl_unredirected\)\ and\ not\ \(test_uncurl\)\ and\ not\ \(test_uncurl_ria_access\)\ and\ not\ \(test_uncurl_store\)\ and\ not\ \(test_uncurl_remove\)\ and\ not\ \(test_uncurl_testremote\)\ and\ not\ \(test_replace_add_archive_content\)\ and\ not\ \(test_annex_remote\)\ and\ not\ \(test_export_remote\)\ and\ not\ \(test_annex_remote_autorepush\)\ and\ not\ \(test_export_remote_autorepush\)\ and\ not\ \(test_typeweb_annex\)\ and\ not\ \(test_typeweb_annex_uncompressed\)\ and\ not\ \(test_typeweb_export\)\ and\ not\ \(test_submodule_url\)\ and\ not\ \(test_uncurl_progress_reporting_to_annex\)\ and\ not\ \(test_archivist_retrieval\)\ and\ not\ \(test_archivist_retrieval_legacy\)\ and\ not\ \(test_auto_if_wanted_data_transfer_path_restriction\)\ and\ not\ \(test_auto_data_transfer\)\ and\ not\ \(test_compressed_file_stay_compressed\)\ and\ not\ \(test_delete_method\)\ and\ not\ \(test_delete_timeout\)\ and\ not\ \(test_http_url_operations\)\ and\ not\ \(test_iter_tar\)\ and\ not\ \(test_ls_file_collection_tarfile\)\ and\ not\ \(test_push_wanted\)\ and\ not\ \(test_transparent_decompression\)\ and\ not\ \(test_tree_with_broken_symlinks\)
============================= test session starts ==============================
platform linux -- Python 3.13.15, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 368 items / 2 errors / 35 deselected / 333 selected

==================================== ERRORS ====================================
__ ERROR collecting datalad_next/patches/tests/test_create_sibling_ghlike.py ___
&#x27;flaky&#x27; not found in `markers` configuration option
___________ ERROR collecting datalad_next/patches/tests/test_push.py ___________
&#x27;ai_generated&#x27; not found in `markers` configuration option
=========================== short test summary info ============================
ERROR datalad_next/patches/tests/test_create_sibling_ghlike.py - Failed: &#x27;flaky&#x27; not found in `markers` configuration option
ERROR datalad_next/patches/tests/test_push.py - Failed: &#x27;ai_generated&#x27; not found in `markers` configuration option
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 35 deselected, 2 errors in 6.27s =======================</pre>

python314Packages.datalad-next
<pre>It is highly recommended to configure Git before using DataLad. Set both &#x27;user.name&#x27; and &#x27;user.email&#x27; configuration variables.
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=datalad_next/commands/tests/test_download.py --ignore-glob=datalad_next/archive_operations/tests/test_tarfile.py -k not\ \(test_uncurl_addurl_unredirected\)\ and\ not\ \(test_uncurl\)\ and\ not\ \(test_uncurl_ria_access\)\ and\ not\ \(test_uncurl_store\)\ and\ not\ \(test_uncurl_remove\)\ and\ not\ \(test_uncurl_testremote\)\ and\ not\ \(test_replace_add_archive_content\)\ and\ not\ \(test_annex_remote\)\ and\ not\ \(test_export_remote\)\ and\ not\ \(test_annex_remote_autorepush\)\ and\ not\ \(test_export_remote_autorepush\)\ and\ not\ \(test_typeweb_annex\)\ and\ not\ \(test_typeweb_annex_uncompressed\)\ and\ not\ \(test_typeweb_export\)\ and\ not\ \(test_submodule_url\)\ and\ not\ \(test_uncurl_progress_reporting_to_annex\)\ and\ not\ \(test_archivist_retrieval\)\ and\ not\ \(test_archivist_retrieval_legacy\)\ and\ not\ \(test_auto_if_wanted_data_transfer_path_restriction\)\ and\ not\ \(test_auto_data_transfer\)\ and\ not\ \(test_compressed_file_stay_compressed\)\ and\ not\ \(test_delete_method\)\ and\ not\ \(test_delete_timeout\)\ and\ not\ \(test_http_url_operations\)\ and\ not\ \(test_iter_tar\)\ and\ not\ \(test_ls_file_collection_tarfile\)\ and\ not\ \(test_push_wanted\)\ and\ not\ \(test_transparent_decompression\)\ and\ not\ \(test_tree_with_broken_symlinks\)
============================= test session starts ==============================
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 368 items / 2 errors / 35 deselected / 333 selected

==================================== ERRORS ====================================
__ ERROR collecting datalad_next/patches/tests/test_create_sibling_ghlike.py ___
&#x27;flaky&#x27; not found in `markers` configuration option
___________ ERROR collecting datalad_next/patches/tests/test_push.py ___________
&#x27;ai_generated&#x27; not found in `markers` configuration option
=========================== short test summary info ============================
ERROR datalad_next/patches/tests/test_create_sibling_ghlike.py - Failed: &#x27;flaky&#x27; not found in `markers` configuration option
ERROR datalad_next/patches/tests/test_push.py - Failed: &#x27;ai_generated&#x27; not found in `markers` configuration option
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 35 deselected, 2 errors in 1.71s =======================</pre>
