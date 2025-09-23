From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.bitarray: 3.6.0 -> 3.7.1
Date: Tue, 23 Sep 2025 06:50:15 +0000
Message-ID: <441846.c3322647274@nixpkgs.nixlore.dev>
In-Reply-To: <441846@nixpkgs.nixlore.dev>
References: <441846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441846#issuecomment-3322647274
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441846`
Commit: `3f7c2865fc17fb6fe24fbaf8e5f4a80fa64274c3`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- blockstream-electrs
- python312Packages.cypherpunkpay
- python312Packages.cypherpunkpay.dist
- python313Packages.cypherpunkpay
- python313Packages.cypherpunkpay.dist

  :white_check_mark: 135 packages built:

- cantoolz
- cantoolz.dist
- echidna
- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist
- esphome
- esphome.dist
- esptool
- esptool.dist
- greaseweazle
- greaseweazle.dist
- home-assistant-component-tests.airtouch5
- home-assistant-component-tests.edl21
- home-assistant-component-tests.lifx
- ki
- ki.dist
- open-webui
- open-webui.dist
- python312Packages.ailment
- python312Packages.ailment.dist
- python312Packages.aiolifx
- python312Packages.aiolifx-connection
- python312Packages.aiolifx-connection.dist
- python312Packages.aiolifx-effects
- python312Packages.aiolifx-effects.dist
- python312Packages.aiolifx-themes
- python312Packages.aiolifx-themes.dist
- python312Packages.aiolifx.dist
- python312Packages.airtouch5py
- python312Packages.airtouch5py.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist
- python312Packages.bitarray
- python312Packages.bitarray.dist
- python312Packages.bitstring
- python312Packages.bitstring.dist
- python312Packages.cle
- python312Packages.cle.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.lxmf
- python312Packages.lxmf.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- python312Packages.pyais
- python312Packages.pyais.dist
- python312Packages.pybloom-live
- python312Packages.pybloom-live.dist
- python312Packages.pysml
- python312Packages.pysml.dist
- python312Packages.pyvex
- python312Packages.pyvex.dist
- python312Packages.rns
- python312Packages.rns.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.sourmash
- python312Packages.sourmash.dist
- python312Packages.spsdk
- python312Packages.spsdk.dist
- python312Packages.web3
- python312Packages.web3.dist
- python313Packages.ailment
- python313Packages.ailment.dist
- python313Packages.aiolifx
- python313Packages.aiolifx-connection
- python313Packages.aiolifx-connection.dist
- python313Packages.aiolifx-effects
- python313Packages.aiolifx-effects.dist
- python313Packages.aiolifx-themes
- python313Packages.aiolifx-themes.dist
- python313Packages.aiolifx.dist
- python313Packages.airtouch5py
- python313Packages.airtouch5py.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.bitarray
- python313Packages.bitarray.dist
- python313Packages.bitstring
- python313Packages.bitstring.dist
- python313Packages.cle
- python313Packages.cle.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.lxmf
- python313Packages.lxmf.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.pyais
- python313Packages.pyais.dist
- python313Packages.pybloom-live
- python313Packages.pybloom-live.dist
- python313Packages.pysml
- python313Packages.pysml.dist
- python313Packages.pyvex
- python313Packages.pyvex.dist
- rns (python313Packages.rns)
- rns.dist (python313Packages.rns.dist)
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.sourmash
- python313Packages.sourmash.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python313Packages.web3
- python313Packages.web3.dist
- resp-app
- sacad
- sacad.dist
- tribler
- tribler.dist

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>2025-09-23T06:40:36Z Saw new header hash=25c3e9331fb3b8bbfe49d7492054e57b052c61f801c0de9ee10b4d5591da66e2 height=31
2025-09-23T06:40:36Z [default] AddToWallet 6c88551b145bd083c548be88b9926e9cd0d107778beb2fd5c8935f8ed6063a95  new Confirmed (block=1af87ec8a778c9082ee3309e07ce625ecacb3569041430907b1df70b54d4199c, height=26, index=0)
2025-09-23T06:40:36Z [default] AddToWallet cc47d6808d009037c8644499fd7c14d65023f666fc46bfd1c43a75ba8da19333  new Confirmed (block=22dbe41635d09957c523db1d0cdb2745b3fc03ccd66d9dda4f65ae9485655460, height=27, index=0)
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread 'test_electrum' panicked at tests/electrum.rs:19:87:
called `Result::unwrap()` on an `Err` value: Error(Msg("failed initializing blocks"), State { next_error: Some(JsonRpc(Transport(SocketError(Os { code: 11, kind: WouldBlock, message: "Resource temporarily unavailable" })))), backtrace: InternalBacktrace { backtrace: None } })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 44.44s

error: test failed, to rerun pass `--test electrum`</pre>

python312Packages.cypherpunkpay
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cypherpunkpay
/nix/store/nbpbl6mwzfy9g81z5s4qcsl2iy0l05nv-python3.12-pyramid-2.0.2/lib/python3.12/site-packages/pyramid/asset.py:2: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  import pkg_resources
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/unit/tools/pbkdf2_test.py --ignore-glob=tests/network/explorers/bitcoin --ignore-glob=tests/network/monero/monero_address_transactions_db_test.py --ignore-glob=tests/network/net/http_client --ignore-glob=tests/network/prices --ignore-glob=tests/network/full_node_clients --ignore-glob=tests/network/ln --ignore-glob=tests/network/monero/monero_test.py --ignore-glob=tests/network/net/tor_client --ignore-glob=tests/network/usecases/calc_monero_address_credits_uc_test.py --ignore-glob=tests/network/usecases/fetch_monero_txs_from_open_node_uc_test.py --ignore-glob=tests/acceptance/views --ignore-glob=tests/acceptance/views_admin --ignore-glob=tests/acceptance/views_donations --ignore-glob=tests/acceptance/views_dummystore -Wignore::DeprecationWarning
ImportError while loading conftest '/build/source/tests/unit/conftest.py'.
tests/unit/conftest.py:3: in <module>
    from cypherpunkpay.db.sqlite_db import SqliteDB
cypherpunkpay/__init__.py:4: in <module>
    from pyramid.config import Configurator
/nix/store/nbpbl6mwzfy9g81z5s4qcsl2iy0l05nv-python3.12-pyramid-2.0.2/lib/python3.12/site-packages/pyramid/config/__init__.py:8: in <module>
    from pyramid.asset import resolve_asset_spec
/nix/store/nbpbl6mwzfy9g81z5s4qcsl2iy0l05nv-python3.12-pyramid-2.0.2/lib/python3.12/site-packages/pyramid/asset.py:2: in <module>
    import pkg_resources
/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/pkg_resources/__init__.py:98: in <module>
    warnings.warn(
E   UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.</pre>

python313Packages.cypherpunkpay
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cypherpunkpay
/nix/store/pc9n49qas82pp89zlq24bd4vrsljqgkl-python3.13-pyramid-2.0.2/lib/python3.13/site-packages/pyramid/asset.py:2: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  import pkg_resources
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/unit/tools/pbkdf2_test.py --ignore-glob=tests/network/explorers/bitcoin --ignore-glob=tests/network/monero/monero_address_transactions_db_test.py --ignore-glob=tests/network/net/http_client --ignore-glob=tests/network/prices --ignore-glob=tests/network/full_node_clients --ignore-glob=tests/network/ln --ignore-glob=tests/network/monero/monero_test.py --ignore-glob=tests/network/net/tor_client --ignore-glob=tests/network/usecases/calc_monero_address_credits_uc_test.py --ignore-glob=tests/network/usecases/fetch_monero_txs_from_open_node_uc_test.py --ignore-glob=tests/acceptance/views --ignore-glob=tests/acceptance/views_admin --ignore-glob=tests/acceptance/views_donations --ignore-glob=tests/acceptance/views_dummystore -Wignore::DeprecationWarning
ImportError while loading conftest '/build/source/tests/unit/conftest.py'.
tests/unit/conftest.py:3: in <module>
    from cypherpunkpay.db.sqlite_db import SqliteDB
cypherpunkpay/__init__.py:4: in <module>
    from pyramid.config import Configurator
/nix/store/pc9n49qas82pp89zlq24bd4vrsljqgkl-python3.13-pyramid-2.0.2/lib/python3.13/site-packages/pyramid/config/__init__.py:8: in <module>
    from pyramid.asset import resolve_asset_spec
/nix/store/pc9n49qas82pp89zlq24bd4vrsljqgkl-python3.13-pyramid-2.0.2/lib/python3.13/site-packages/pyramid/asset.py:2: in <module>
    import pkg_resources
/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/pkg_resources/__init__.py:98: in <module>
    warnings.warn(
E   UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.</pre>
