From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charls: 2.4.2 -> 2.4.3
Date: Sat, 07 Mar 2026 12:20:53 +0000
Message-ID: <496357.c4016357268@nixpkgs.nixlore.dev>
In-Reply-To: <496357@nixpkgs.nixlore.dev>
References: <496357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496357#issuecomment-4016357268
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496357`
Commit: [`510d15adf2ab9fec7afb27b465c1a5537b8ea82f`](https://github.com/NixOS/nixpkgs/commit/510d15adf2ab9fec7afb27b465c1a5537b8ea82f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/510d15adf2ab9fec7afb27b465c1a5537b8ea82f..pull/496357/head))
Merge: [`5db0f2807976ee118cbd512135cc0bcb9cbace0e`](https://github.com/NixOS/nixpkgs/commit/5db0f2807976ee118cbd512135cc0bcb9cbace0e)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/22797205539

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- python313Packages.fabio
- python313Packages.fabio.dist
- python313Packages.hdf5plugin
- python313Packages.hdf5plugin.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.nexusformat
- python313Packages.nexusformat.dist
- python314Packages.fabio
- python314Packages.fabio.dist
- python314Packages.hdf5plugin
- python314Packages.hdf5plugin.dist
- python314Packages.highdicom
- python314Packages.highdicom.dist
- python314Packages.nexusformat
- python314Packages.nexusformat.dist
- silx
- silx.dist

  :white_check_mark: 20 packages built:

- charls
- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist
- orthanc
- orthanc-framework
- orthanc-plugin-dicomweb
- orthanc.dev
- orthanc.doc
- python313Packages.pillow-jpls
- python313Packages.pillow-jpls.dist
- python313Packages.pyjpegls
- python313Packages.pyjpegls.dist
- python314Packages.pillow-jpls
- python314Packages.pillow-jpls.dist
- python314Packages.pyjpegls
- python314Packages.pyjpegls.dist

---

Error logs: `x86_64-linux`

python313Packages.hdf5plugin
<pre>testLZ4 (__main__.TestHDF5PluginRead.testLZ4)
Test reading lz4 compressed data ... ok
testSZ (__main__.TestHDF5PluginRead.testSZ)
Test reading SZ compressed data ... ok
testSZ3 (__main__.TestHDF5PluginRead.testSZ3)
Test reading and witing SZ3 compressed data ... Only absolute and norm2 modes properly tested
Only absolute and norm2 modes properly tested
ok
testSperrV0_1 (__main__.TestHDF5PluginRead.testSperrV0_1)
Test reading Sperr compressed data with v0.1 of the filter ... ok
testSperrV0_2MissingValue (__main__.TestHDF5PluginRead.testSperrV0_2MissingValue)
Test reading Sperr compressed data with NaN values ... ok
testZfp (__main__.TestHDF5PluginRead.testZfp)
Test reading ZFP compressed data ... ok
testBZip2 (hdf5plugin.test.TestHDF5PluginRW.testBZip2)
Write/read test with BZip2 filter plugin ... ok
testBitshuffle (hdf5plugin.test.TestHDF5PluginRW.testBitshuffle)
Write/read test with bitshuffle filter plugin ... ok
testBlosc (hdf5plugin.test.TestHDF5PluginRW.testBlosc)
Write/read test with blosc filter plugin ... /nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux/setup: line 1765:  1559 Segmentation fault         (core dumped) python test/test.py</pre>

python313Packages.highdicom
<pre>tests/test_sc.py: 16 warnings
tests/test_seg.py: 17960 warnings
  /nix/store/676k9kw6am8m3wd8fnsabqg8gf923dxn-python3.13-pylibjpeg-openjpeg-2.5.0/lib/python3.13/site-packages/openjpeg/utils.py:693: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_buffer(

tests/test_frame.py: 5 warnings
tests/test_seg.py: 10740 warnings
  /nix/store/676k9kw6am8m3wd8fnsabqg8gf923dxn-python3.13-pylibjpeg-openjpeg-2.5.0/lib/python3.13/site-packages/openjpeg/utils.py:548: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_array(

tests/test_image.py::test_combined_transform_all_test_files
tests/test_image.py::test_imread_all_test_files[/nix/store/srdmni2iapr8hlwwv7wqi3wiqz55gj27-python3.13-pydicom-3.0.1/lib/python3.13/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
tests/test_io.py::test_all_images[/nix/store/srdmni2iapr8hlwwv7wqi3wiqz55gj27-python3.13-pydicom-3.0.1/lib/python3.13/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
  /nix/store/srdmni2iapr8hlwwv7wqi3wiqz55gj27-python3.13-pydicom-3.0.1/lib/python3.13/site-packages/pydicom/pixels/decoders/base.py:814: UserWarning: The pixel data is 8320 bytes long, which indicates it contains 128 bytes of excess padding to be removed
    warn_and_log(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::TestBase::test_series_datetime - ValueError: &#x27;series_time&#x27; must not be later than content time.
========== 1 failed, 1897 passed, 28859 warnings in 508.28s (0:08:28) ==========</pre>

python314Packages.hdf5plugin
<pre>testLZ4 (__main__.TestHDF5PluginRead.testLZ4)
Test reading lz4 compressed data ... ok
testSZ (__main__.TestHDF5PluginRead.testSZ)
Test reading SZ compressed data ... ok
testSZ3 (__main__.TestHDF5PluginRead.testSZ3)
Test reading and witing SZ3 compressed data ... Only absolute and norm2 modes properly tested
Only absolute and norm2 modes properly tested
ok
testSperrV0_1 (__main__.TestHDF5PluginRead.testSperrV0_1)
Test reading Sperr compressed data with v0.1 of the filter ... ok
testSperrV0_2MissingValue (__main__.TestHDF5PluginRead.testSperrV0_2MissingValue)
Test reading Sperr compressed data with NaN values ... ok
testZfp (__main__.TestHDF5PluginRead.testZfp)
Test reading ZFP compressed data ... ok
testBZip2 (hdf5plugin.test.TestHDF5PluginRW.testBZip2)
Write/read test with BZip2 filter plugin ... ok
testBitshuffle (hdf5plugin.test.TestHDF5PluginRW.testBitshuffle)
Write/read test with bitshuffle filter plugin ... ok
testBlosc (hdf5plugin.test.TestHDF5PluginRW.testBlosc)
Write/read test with blosc filter plugin ... /nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux/setup: line 1765:  1621 Segmentation fault         (core dumped) python test/test.py</pre>

python314Packages.highdicom
<pre>tests/test_sc.py: 16 warnings
tests/test_seg.py: 17960 warnings
  /nix/store/f59cbjrhncp865qlcwr7bmqknsr8vlxd-python3.14-pylibjpeg-openjpeg-2.5.0/lib/python3.14/site-packages/openjpeg/utils.py:693: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_buffer(

tests/test_frame.py: 5 warnings
tests/test_seg.py: 10740 warnings
  /nix/store/f59cbjrhncp865qlcwr7bmqknsr8vlxd-python3.14-pylibjpeg-openjpeg-2.5.0/lib/python3.14/site-packages/openjpeg/utils.py:548: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_array(

tests/test_image.py::test_combined_transform_all_test_files
tests/test_image.py::test_imread_all_test_files[/nix/store/py76p166marp7pb1kxbqbvgbxfadwzl7-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
tests/test_io.py::test_all_images[/nix/store/py76p166marp7pb1kxbqbvgbxfadwzl7-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
  /nix/store/py76p166marp7pb1kxbqbvgbxfadwzl7-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/pixels/decoders/base.py:814: UserWarning: The pixel data is 8320 bytes long, which indicates it contains 128 bytes of excess padding to be removed
    warn_and_log(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::TestBase::test_series_datetime - ValueError: &#x27;series_time&#x27; must not be later than content time.
========== 1 failed, 1897 passed, 28859 warnings in 248.86s (0:04:08) ==========</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.highdicom
- python313Packages.highdicom.dist
- python314Packages.highdicom
- python314Packages.highdicom.dist

  :white_check_mark: 34 packages built:

- charls
- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist
- orthanc
- orthanc-framework
- orthanc-plugin-dicomweb
- orthanc.dev
- orthanc.doc
- python313Packages.fabio
- python313Packages.fabio.dist
- python313Packages.hdf5plugin
- python313Packages.hdf5plugin.dist
- python313Packages.nexusformat
- python313Packages.nexusformat.dist
- python313Packages.pillow-jpls
- python313Packages.pillow-jpls.dist
- python313Packages.pyjpegls
- python313Packages.pyjpegls.dist
- python314Packages.fabio
- python314Packages.fabio.dist
- python314Packages.hdf5plugin
- python314Packages.hdf5plugin.dist
- python314Packages.nexusformat
- python314Packages.nexusformat.dist
- python314Packages.pillow-jpls
- python314Packages.pillow-jpls.dist
- python314Packages.pyjpegls
- python314Packages.pyjpegls.dist
- silx
- silx.dist

---

Error logs: `aarch64-linux`

python313Packages.highdicom
<pre>tests/test_sc.py: 16 warnings
tests/test_seg.py: 17960 warnings
  /nix/store/2chzrh7900qfjq3r89vj6bi3gnxqjnx6-python3.13-pylibjpeg-openjpeg-2.5.0/lib/python3.13/site-packages/openjpeg/utils.py:693: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_buffer(

tests/test_frame.py: 5 warnings
tests/test_seg.py: 10740 warnings
  /nix/store/2chzrh7900qfjq3r89vj6bi3gnxqjnx6-python3.13-pylibjpeg-openjpeg-2.5.0/lib/python3.13/site-packages/openjpeg/utils.py:548: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_array(

tests/test_image.py::test_combined_transform_all_test_files
tests/test_image.py::test_imread_all_test_files[/nix/store/mdgk2ir8cmy2mylnrlvgxfbw26rsj28v-python3.13-pydicom-3.0.1/lib/python3.13/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
tests/test_io.py::test_all_images[/nix/store/mdgk2ir8cmy2mylnrlvgxfbw26rsj28v-python3.13-pydicom-3.0.1/lib/python3.13/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
  /nix/store/mdgk2ir8cmy2mylnrlvgxfbw26rsj28v-python3.13-pydicom-3.0.1/lib/python3.13/site-packages/pydicom/pixels/decoders/base.py:814: UserWarning: The pixel data is 8320 bytes long, which indicates it contains 128 bytes of excess padding to be removed
    warn_and_log(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::TestBase::test_series_datetime - ValueError: &#x27;series_time&#x27; must not be later than content time.
========== 1 failed, 1897 passed, 28859 warnings in 277.47s (0:04:37) ==========</pre>

python314Packages.highdicom
<pre>tests/test_sc.py: 16 warnings
tests/test_seg.py: 17960 warnings
  /nix/store/pmf9dn6bgs69f98d89s32qfsj9yxmgwm-python3.14-pylibjpeg-openjpeg-2.5.0/lib/python3.14/site-packages/openjpeg/utils.py:693: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_buffer(

tests/test_frame.py: 5 warnings
tests/test_seg.py: 10740 warnings
  /nix/store/pmf9dn6bgs69f98d89s32qfsj9yxmgwm-python3.14-pylibjpeg-openjpeg-2.5.0/lib/python3.14/site-packages/openjpeg/utils.py:548: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_array(

tests/test_image.py::test_combined_transform_all_test_files
tests/test_image.py::test_imread_all_test_files[/nix/store/cv6bzimza1cqpa2gvb2vmpayjc6mvyfy-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
tests/test_io.py::test_all_images[/nix/store/cv6bzimza1cqpa2gvb2vmpayjc6mvyfy-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
  /nix/store/cv6bzimza1cqpa2gvb2vmpayjc6mvyfy-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/pixels/decoders/base.py:814: UserWarning: The pixel data is 8320 bytes long, which indicates it contains 128 bytes of excess padding to be removed
    warn_and_log(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::TestBase::test_series_datetime - ValueError: &#x27;series_time&#x27; must not be later than content time.
========== 1 failed, 1897 passed, 28859 warnings in 178.09s (0:02:58) ==========</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist

  :white_check_mark: 23 packages built:

- charls
- python313Packages.fabio
- python313Packages.fabio.dist
- python313Packages.hdf5plugin
- python313Packages.hdf5plugin.dist
- python313Packages.nexusformat
- python313Packages.nexusformat.dist
- python313Packages.pillow-jpls
- python313Packages.pillow-jpls.dist
- python313Packages.pyjpegls
- python313Packages.pyjpegls.dist
- python314Packages.fabio
- python314Packages.fabio.dist
- python314Packages.hdf5plugin
- python314Packages.hdf5plugin.dist
- python314Packages.nexusformat
- python314Packages.nexusformat.dist
- python314Packages.pillow-jpls
- python314Packages.pillow-jpls.dist
- python314Packages.pyjpegls
- python314Packages.pyjpegls.dist
- silx
- silx.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 29 packages built:

- charls
- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist
- python313Packages.fabio
- python313Packages.fabio.dist
- python313Packages.hdf5plugin
- python313Packages.hdf5plugin.dist
- python313Packages.nexusformat
- python313Packages.nexusformat.dist
- python313Packages.pillow-jpls
- python313Packages.pillow-jpls.dist
- python313Packages.pyjpegls
- python313Packages.pyjpegls.dist
- python314Packages.fabio
- python314Packages.fabio.dist
- python314Packages.hdf5plugin
- python314Packages.hdf5plugin.dist
- python314Packages.nexusformat
- python314Packages.nexusformat.dist
- python314Packages.pillow-jpls
- python314Packages.pillow-jpls.dist
- python314Packages.pyjpegls
- python314Packages.pyjpegls.dist
- silx
- silx.dist
