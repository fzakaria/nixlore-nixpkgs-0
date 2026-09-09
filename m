From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.crcmod: migrate to pyproject
Date: Wed, 09 Sep 2026 22:39:15 +0000
Message-ID: <561573.c5609702216@nixpkgs.nixlore.dev>
In-Reply-To: <561573@nixpkgs.nixlore.dev>
References: <561573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561573#issuecomment-5609702216
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561573`
Commit: `cc9d7e21b41a613ca0ae949053dc5aec9e9bf517`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.bip-utils
- python314Packages.bip-utils

  :x: 3 packages failed to build:

- coolercontrol.coolercontrold
- gnomeExtensions.freon
- liquidctl

  :white_check_mark: 48 packages built:

- cve-bin-tool
- esphome
- esphome-device-builder
- glasgow
- google-cloud-sdk
- google-cloud-sdk-gce
- greaseweazle
- libfx2 (python314Packages.fx2)
- nitrokey-app2
- pynitrokey
- python313Packages.aiooss2
- python313Packages.apache-beam
- python313Packages.clu
- python313Packages.crcmod
- python313Packages.dm-sonnet
- python313Packages.dvc-oss
- python313Packages.fx2
- python313Packages.liquidctl
- python313Packages.mlcroissant
- python313Packages.nitrokey
- python313Packages.oss2
- python313Packages.ossfs
- python313Packages.pymysensors
- python313Packages.pynitrokey
- python313Packages.smp
- python313Packages.smpclient
- python313Packages.spsdk
- python313Packages.tensorflow-datasets
- python314Packages.aiooss2
- python314Packages.apache-beam
- python314Packages.crcmod
- python314Packages.dvc-oss
- python314Packages.liquidctl
- python314Packages.mlcroissant
- python314Packages.nitrokey
- python314Packages.oss2
- python314Packages.ossfs
- python314Packages.pymysensors
- python314Packages.pynitrokey
- python314Packages.smp
- python314Packages.smpclient
- python314Packages.spsdk
- qcsuper
- scoutsuite
- smpmgr
- tests.home-assistant-components.mysensors
- tockloader
- ubidump

---

liquidctl
<pre>    class _usb_descriptor_header(Structure):

tests/test_api.py::test_modified_readme_example
  /nix/store/9jjdghr3a8hbp82wkwadd6w2ybfqvjja-python3.14-pyusb-1.3.1/lib/python3.14/site-packages/usb/backend/libusb0.py:78: DeprecationWarning: Due to &#x27;_pack_&#x27;, the &#x27;_usb_string_descriptor&#x27; Structure will use memory layout compatible with MSVC (Windows). If this is intended, set _layout_ to &#x27;ms&#x27;. The implicit default is deprecated and slated to become an error in Python 3.19.
    class _usb_string_descriptor(Structure):

tests/test_api.py::test_modified_readme_example
  /nix/store/9jjdghr3a8hbp82wkwadd6w2ybfqvjja-python3.14-pyusb-1.3.1/lib/python3.14/site-packages/usb/backend/libusb0.py:127: DeprecationWarning: Due to &#x27;_pack_&#x27;, the &#x27;_usb_device_descriptor&#x27; Structure will use memory layout compatible with MSVC (Windows). If this is intended, set _layout_ to &#x27;ms&#x27;. The implicit default is deprecated and slated to become an error in Python 3.19.
    class _usb_device_descriptor(Structure, _PackPolicy):

tests/test_kraken3.py::test_krakenz3_screen_not_totally_broken
  /build/source/liquidctl/driver/kraken3.py:879: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    .getdata()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_asus_ryuo.py:52: TODO: implement expected status values
SKIPPED [1] tests/test_kraken3.py:554: Currently broken with pillow &gt;= 10.2.0 (see #661)
FAILED tests/test_keyval.py::test_fs_backend_stores_honor_load_store_locking - AssertionError: assert 0 == -1
============ 1 failed, 533 passed, 2 skipped, 4 warnings in 27.75s =============</pre>
