From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Tue, 28 Oct 2025 18:54:41 +0000
Message-ID: <455630.c3458029202@nixpkgs.nixlore.dev>
In-Reply-To: <455630@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#issuecomment-3458029202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455630`
Commit: `82ce2223ea4054847637098d479488a7029279b8`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- blockstream-electrs
- electrum
- electrum.dist

  :white_check_mark: 16 packages built:

- electron-cash
- electron-cash.dist
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- python312Packages.trezor
- python312Packages.trezor-agent
- python312Packages.trezor-agent.dist
- python312Packages.trezor.dist
- python313Packages.trezor
- trezor-agent (python313Packages.trezor-agent)
- trezor-agent.dist (python313Packages.trezor-agent.dist)
- python313Packages.trezor.dist
- trezorctl
- trezorctl.dist

---

Error logs: `x86_64-linux`

electrum
<pre>    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_0_4_trezor_multiacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_0_4_trezor_singleacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_1_1_trezor_multiacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_1_1_trezor_singleacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_2_0_trezor_multiacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_2_0_trezor_singleacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_3_2_trezor_multiacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_3_2_trezor_singleacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_4_3_trezor_multiacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_4_3_trezor_singleacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_5_4_trezor_multiacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_5_4_trezor_singleacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_7_18_trezor_singleacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_8_3_trezor_singleacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
FAILED tests/test_storage_upgrade.py::TestStorageUpgrade::test_upgrade_from_client_2_9_3_trezor_singleacc - Exception: Error loading trezor plugin: ValueError(&quot;invalid literal for int...
====== 15 failed, 802 passed, 5 skipped, 15 warnings in 136.75s (0:02:16) ======</pre>
