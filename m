From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.binaryornot: migrate to pyproject
Date: Sat, 06 Jun 2026 11:45:23 +0000
Message-ID: <528735.c4638417371@nixpkgs.nixlore.dev>
In-Reply-To: <528735@nixpkgs.nixlore.dev>
References: <528735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528735#issuecomment-4638417371
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528735`
Commit: [`52991c2d160d8d12821bcf3b8418f11b73706064`](https://github.com/NixOS/nixpkgs/commit/52991c2d160d8d12821bcf3b8418f11b73706064) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52991c2d160d8d12821bcf3b8418f11b73706064..pull/528735/head))
Merge: [`aead9a23f65dde3eeb04447398dda764d59df7f1`](https://github.com/NixOS/nixpkgs/commit/aead9a23f65dde3eeb04447398dda764d59df7f1)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27058707258

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- python313Packages.extractcode
- python313Packages.extractcode.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.typecode
- python313Packages.typecode.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.extractcode
- python314Packages.extractcode.dist
- python314Packages.scancode-toolkit
- python314Packages.scancode-toolkit.dist
- python314Packages.typecode
- python314Packages.typecode.dist

  :white_check_mark: 72 packages built:

- amberol
- aws-sam-cli
- aws-sam-cli.dist
- bitbake-language-server
- bitbake-language-server.dist
- caerbannog
- clickable
- clickable.dist
- cookiecutter (python313Packages.cookiecutter)
- cookiecutter.dist (python313Packages.cookiecutter.dist)
- cruft
- cruft.dist
- dpt-rp1-py
- dpt-rp1-py.dist
- nb-cli
- nb-cli.dist
- oelint-adv
- oelint-adv.dist
- python313Packages.anytree
- python313Packages.anytree.dist
- python313Packages.binaryornot
- python313Packages.binaryornot.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.pickpack
- python313Packages.pickpack.dist
- python313Packages.pyebus
- python313Packages.pyebus.dist
- python313Packages.pyscaffoldext-cookiecutter
- python313Packages.pyscaffoldext-cookiecutter.dist
- reuse (python313Packages.reuse)
- reuse.dist (python313Packages.reuse.dist)
- reuse.doc (python313Packages.reuse.doc)
- reuse.man (python313Packages.reuse.man)
- python313Packages.spsdk
- python313Packages.spsdk.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.test2ref
- python313Packages.test2ref.dist
- python314Packages.anytree
- python314Packages.anytree.dist
- python314Packages.binaryornot
- python314Packages.binaryornot.dist
- python314Packages.cookiecutter
- python314Packages.cookiecutter.dist
- python314Packages.devito
- python314Packages.devito.dist
- python314Packages.pickpack
- python314Packages.pickpack.dist
- python314Packages.pyebus
- python314Packages.pyebus.dist
- python314Packages.pyscaffoldext-cookiecutter
- python314Packages.pyscaffoldext-cookiecutter.dist
- python314Packages.reuse
- python314Packages.reuse.dist
- python314Packages.reuse.doc
- python314Packages.reuse.man
- python314Packages.spsdk
- python314Packages.spsdk.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- python314Packages.test2ref
- python314Packages.test2ref.dist
- sbomnix
- sbomnix.dist
- shrinkray
- shrinkray.dist

---

Error logs: `x86_64-linux`

atopile
<pre>test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
= 1 failed, 1344 passed, 26 skipped, 21 xfailed, 4 warnings in 127.79s (0:02:07) =</pre>

python313Packages.typecode
<pre>        assert not get_mimetype_python(test_file)
        assert not is_text(test_file)
        assert not is_archive(test_file)
        if not is_arm_architecture():
            # this is failing on mac libmagic installed from homebrew
&gt;           assert is_media(test_file)
E           AssertionError: assert False
E            +  where False = is_media(&#x27;/build/source/tests/data/contenttype/media/Image1.img&#x27;)

tests/test_contenttype.py:330: AssertionError
=============================== warnings summary ===============================
tests/test_contenttype.py::TestContentTypeComplex::test_symbolink_links
  /nix/store/nbp1p8f9a63c3vyv1ajhwjaa9429cacr-python3.13-commoncode-32.4.2/lib/python3.13/site-packages/commoncode/archive.py:65: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tar.extractall(target_dir, members=to_extract)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_contenttype.py::TestContentTypeComplex::test_media_image_img - AssertionError: assert False
XFAIL tests/test_contenttype.py::TestContentTypeComplex::test_text_rsync_file_is_not_octet_stream
======== 1 failed, 24 passed, 1 skipped, 1 xfailed, 1 warning in 10.53s ========</pre>

python314Packages.atopile
<pre>test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/i21lsh55ihmzihfj8pfk4gqnb4y9jj2m-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/i21lsh55ihmzihfj8pfk4gqnb4y9jj2m-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/i21lsh55ihmzihfj8pfk4gqnb4y9jj2m-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/i21lsh55ihmzihfj8pfk4gqnb4y9jj2m-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
= 1 failed, 1344 passed, 26 skipped, 21 xfailed, 4 warnings in 128.65s (0:02:08) =</pre>

python314Packages.typecode
<pre>        assert not get_mimetype_python(test_file)
        assert not is_text(test_file)
        assert not is_archive(test_file)
        if not is_arm_architecture():
            # this is failing on mac libmagic installed from homebrew
&gt;           assert is_media(test_file)
E           AssertionError: assert False
E            +  where False = is_media(&#x27;/build/source/tests/data/contenttype/media/Image1.img&#x27;)

tests/test_contenttype.py:330: AssertionError
=============================== warnings summary ===============================
src/typecode/contenttype.py:953
  /build/source/src/typecode/contenttype.py:953: SyntaxWarning: &#x27;return&#x27; in a &#x27;finally&#x27; block
    return content

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_contenttype.py::TestContentTypeComplex::test_media_image_img - AssertionError: assert False
XFAIL tests/test_contenttype.py::TestContentTypeComplex::test_text_rsync_file_is_not_octet_stream
======== 1 failed, 24 passed, 1 skipped, 1 xfailed, 1 warning in 14.20s ========</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.extractcode
- python313Packages.extractcode.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python314Packages.extractcode
- python314Packages.extractcode.dist
- python314Packages.scancode-toolkit
- python314Packages.scancode-toolkit.dist

  :white_check_mark: 80 packages built:

- amberol
- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- aws-sam-cli
- aws-sam-cli.dist
- bitbake-language-server
- bitbake-language-server.dist
- caerbannog
- clickable
- clickable.dist
- cookiecutter (python313Packages.cookiecutter)
- cookiecutter.dist (python313Packages.cookiecutter.dist)
- cruft
- cruft.dist
- dpt-rp1-py
- dpt-rp1-py.dist
- nb-cli
- nb-cli.dist
- oelint-adv
- oelint-adv.dist
- python313Packages.anytree
- python313Packages.anytree.dist
- python313Packages.binaryornot
- python313Packages.binaryornot.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.pickpack
- python313Packages.pickpack.dist
- python313Packages.pyebus
- python313Packages.pyebus.dist
- python313Packages.pyscaffoldext-cookiecutter
- python313Packages.pyscaffoldext-cookiecutter.dist
- reuse (python313Packages.reuse)
- reuse.dist (python313Packages.reuse.dist)
- reuse.doc (python313Packages.reuse.doc)
- reuse.man (python313Packages.reuse.man)
- python313Packages.spsdk
- python313Packages.spsdk.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.test2ref
- python313Packages.test2ref.dist
- python313Packages.typecode
- python313Packages.typecode.dist
- python314Packages.anytree
- python314Packages.anytree.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.binaryornot
- python314Packages.binaryornot.dist
- python314Packages.cookiecutter
- python314Packages.cookiecutter.dist
- python314Packages.devito
- python314Packages.devito.dist
- python314Packages.pickpack
- python314Packages.pickpack.dist
- python314Packages.pyebus
- python314Packages.pyebus.dist
- python314Packages.pyscaffoldext-cookiecutter
- python314Packages.pyscaffoldext-cookiecutter.dist
- python314Packages.reuse
- python314Packages.reuse.dist
- python314Packages.reuse.doc
- python314Packages.reuse.man
- python314Packages.spsdk
- python314Packages.spsdk.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- python314Packages.test2ref
- python314Packages.test2ref.dist
- python314Packages.typecode
- python314Packages.typecode.dist
- sbomnix
- sbomnix.dist
- shrinkray
- shrinkray.dist

---

Error logs: `aarch64-linux`

python313Packages.extractcode
<pre>tests/test_archive.py::TestZip::test_extract_zip_with_timezone
tests/test_archive.py::TestZip::test_extract_zip_with_timezone_2
tests/test_archive.py::TestZip::test_extract_zip_with_timezone_2
  /nix/store/7f1ia08qqk2smahjjgm60zqw7n3mz10r-python3.13-commoncode-32.4.2/lib/python3.13/site-packages/commoncode/date.py:28: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    utc_date = datetime.utcfromtimestamp(mtime)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_archive.py::TestGetExtractorTest::test_windows_media_player_skins_are_zip - assert [functools.pa...fffef8bdbc0&gt;)] == []
FAILED tests/test_archive.py::TestZip::test_get_best_handler_nuget_is_selected_over_zip - AssertionError: assert Handler(name=&#x27;Nuget&#x27;, filetypes=(&#x27;zip archive&#x27;, &#x27;mic...
FAILED tests/test_archive.py::TestZip::test_get_best_handler_nuget_is_selected_over_zip2 - AssertionError: assert Handler(name=&#x27;Nuget&#x27;, filetypes=(&#x27;zip archive&#x27;, &#x27;mic...
FAILED tests/test_archive.py::TestZip::test_get_best_handler_nuget_is_selected_over_zip3 - AssertionError: assert Handler(name=&#x27;Nuget&#x27;, filetypes=(&#x27;zip archive&#x27;, &#x27;mic...
XFAIL tests/test_archive.py::TestZip::test_extract_zip_with_relative_path_deeply_nested_with_7zip_posix_py3 - Expectations are different on Windows and this may fail on Windows
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data_py3 - Fails for now on Python 3
XFAIL tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_rar_with_weird_filenames_with_sevenzip_posix
XFAIL tests/test_archive.py::TestUncompressGzip::test_uncompress_gzip_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_misc_webkit_opensource_patches_sync_xhr_patch
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_problematic_opensso_patch
====== 4 failed, 496 passed, 30 skipped, 7 xfailed, 19 warnings in 26.46s ======</pre>

python314Packages.extractcode
<pre>tests/test_archive.py::TestZip::test_extract_zip_with_timezone
tests/test_archive.py::TestZip::test_extract_zip_with_timezone_2
tests/test_archive.py::TestZip::test_extract_zip_with_timezone_2
  /nix/store/cpa9dibaykdjvh7h65a52r74v52a3b2f-python3.14-commoncode-32.4.2/lib/python3.14/site-packages/commoncode/date.py:28: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    utc_date = datetime.utcfromtimestamp(mtime)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_archive.py::TestGetExtractorTest::test_windows_media_player_skins_are_zip - assert [functools.pa...fffee5df110&gt;)] == []
FAILED tests/test_archive.py::TestZip::test_get_best_handler_nuget_is_selected_over_zip - AssertionError: assert Handler(name=&#x27;Nuget&#x27;, filetypes=(&#x27;zip archive&#x27;, &#x27;mic...
FAILED tests/test_archive.py::TestZip::test_get_best_handler_nuget_is_selected_over_zip2 - AssertionError: assert Handler(name=&#x27;Nuget&#x27;, filetypes=(&#x27;zip archive&#x27;, &#x27;mic...
FAILED tests/test_archive.py::TestZip::test_get_best_handler_nuget_is_selected_over_zip3 - AssertionError: assert Handler(name=&#x27;Nuget&#x27;, filetypes=(&#x27;zip archive&#x27;, &#x27;mic...
XFAIL tests/test_archive.py::TestZip::test_extract_zip_with_relative_path_deeply_nested_with_7zip_posix_py3 - Expectations are different on Windows and this may fail on Windows
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data_py3 - Fails for now on Python 3
XFAIL tests/test_archive.py::TestUncompressGzip::test_uncompress_gzip_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_rar_with_weird_filenames_with_sevenzip_posix
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_misc_webkit_opensource_patches_sync_xhr_patch
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_problematic_opensso_patch
====== 4 failed, 496 passed, 30 skipped, 7 xfailed, 23 warnings in 17.42s ======</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- dpt-rp1-py
- dpt-rp1-py.dist

  :white_check_mark: 59 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- bitbake-language-server
- bitbake-language-server.dist
- caerbannog
- clickable
- clickable.dist
- cookiecutter (python313Packages.cookiecutter)
- cookiecutter.dist (python313Packages.cookiecutter.dist)
- cruft
- cruft.dist
- nb-cli
- nb-cli.dist
- oelint-adv
- oelint-adv.dist
- python313Packages.anytree
- python313Packages.anytree.dist
- python313Packages.binaryornot
- python313Packages.binaryornot.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.pickpack
- python313Packages.pickpack.dist
- python313Packages.pyebus
- python313Packages.pyebus.dist
- python313Packages.pyscaffoldext-cookiecutter
- python313Packages.pyscaffoldext-cookiecutter.dist
- reuse (python313Packages.reuse)
- reuse.dist (python313Packages.reuse.dist)
- reuse.doc (python313Packages.reuse.doc)
- reuse.man (python313Packages.reuse.man)
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python313Packages.test2ref
- python313Packages.test2ref.dist
- python314Packages.anytree
- python314Packages.anytree.dist
- python314Packages.binaryornot
- python314Packages.binaryornot.dist
- python314Packages.cookiecutter
- python314Packages.cookiecutter.dist
- python314Packages.devito
- python314Packages.devito.dist
- python314Packages.pickpack
- python314Packages.pickpack.dist
- python314Packages.pyebus
- python314Packages.pyebus.dist
- python314Packages.pyscaffoldext-cookiecutter
- python314Packages.pyscaffoldext-cookiecutter.dist
- python314Packages.reuse
- python314Packages.reuse.dist
- python314Packages.reuse.doc
- python314Packages.reuse.man
- python314Packages.spsdk
- python314Packages.spsdk.dist
- python314Packages.test2ref
- python314Packages.test2ref.dist
- sbomnix
- sbomnix.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- dpt-rp1-py
- dpt-rp1-py.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python314Packages.stytra
- python314Packages.stytra.dist

  :white_check_mark: 59 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- bitbake-language-server
- bitbake-language-server.dist
- caerbannog
- clickable
- clickable.dist
- cookiecutter (python313Packages.cookiecutter)
- cookiecutter.dist (python313Packages.cookiecutter.dist)
- cruft
- cruft.dist
- nb-cli
- nb-cli.dist
- oelint-adv
- oelint-adv.dist
- python313Packages.anytree
- python313Packages.anytree.dist
- python313Packages.binaryornot
- python313Packages.binaryornot.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.pickpack
- python313Packages.pickpack.dist
- python313Packages.pyebus
- python313Packages.pyebus.dist
- python313Packages.pyscaffoldext-cookiecutter
- python313Packages.pyscaffoldext-cookiecutter.dist
- reuse (python313Packages.reuse)
- reuse.dist (python313Packages.reuse.dist)
- reuse.doc (python313Packages.reuse.doc)
- reuse.man (python313Packages.reuse.man)
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python313Packages.test2ref
- python313Packages.test2ref.dist
- python314Packages.anytree
- python314Packages.anytree.dist
- python314Packages.binaryornot
- python314Packages.binaryornot.dist
- python314Packages.cookiecutter
- python314Packages.cookiecutter.dist
- python314Packages.devito
- python314Packages.devito.dist
- python314Packages.pickpack
- python314Packages.pickpack.dist
- python314Packages.pyebus
- python314Packages.pyebus.dist
- python314Packages.pyscaffoldext-cookiecutter
- python314Packages.pyscaffoldext-cookiecutter.dist
- python314Packages.reuse
- python314Packages.reuse.dist
- python314Packages.reuse.doc
- python314Packages.reuse.man
- python314Packages.spsdk
- python314Packages.spsdk.dist
- python314Packages.test2ref
- python314Packages.test2ref.dist
- sbomnix
- sbomnix.dist
