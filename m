From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bittensor: init at 10.5.0
Date: Mon, 18 May 2026 18:08:40 +0000
Message-ID: <517497.c4480503376@nixpkgs.nixlore.dev>
In-Reply-To: <517497@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497#issuecomment-4480503376
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517497`
Commit: [`40e85456c600af5f5d0c596505ab82e5872bd09b`](https://github.com/NixOS/nixpkgs/commit/40e85456c600af5f5d0c596505ab82e5872bd09b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40e85456c600af5f5d0c596505ab82e5872bd09b..pull/517497/head))
Merge: [`99361481c954520e6cb4fea1a04b7af2f91c438f`](https://github.com/NixOS/nixpkgs/commit/99361481c954520e6cb4fea1a04b7af2f91c438f)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/26048787798

---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- btcli (python313Packages.bittensor-cli)
- btcli.dist (python313Packages.bittensor-cli.dist)
- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.bittensor
- python313Packages.bittensor-drand
- python313Packages.bittensor-drand.dist
- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
- python313Packages.bittensor.dist
- python313Packages.cyscale
- python313Packages.cyscale.dist
- python313Packages.msgpack-numpy-opentensor
- python313Packages.msgpack-numpy-opentensor.dist
- python313Packages.python-statemachine
- python313Packages.python-statemachine.dist
- python314Packages.async-substrate-interface
- python314Packages.async-substrate-interface.dist
- python314Packages.bittensor
- python314Packages.bittensor-cli
- python314Packages.bittensor-cli.dist
- python314Packages.bittensor-drand
- python314Packages.bittensor-drand.dist
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist
- python314Packages.bittensor.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist
- python314Packages.msgpack-numpy-opentensor
- python314Packages.msgpack-numpy-opentensor.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---
### `aarch64-linux`

  :white_check_mark: 32 packages built:

- btcli (python313Packages.bittensor-cli)
- btcli.dist (python313Packages.bittensor-cli.dist)
- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.bittensor
- python313Packages.bittensor-drand
- python313Packages.bittensor-drand.dist
- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
- python313Packages.bittensor.dist
- python313Packages.cyscale
- python313Packages.cyscale.dist
- python313Packages.msgpack-numpy-opentensor
- python313Packages.msgpack-numpy-opentensor.dist
- python313Packages.python-statemachine
- python313Packages.python-statemachine.dist
- python314Packages.async-substrate-interface
- python314Packages.async-substrate-interface.dist
- python314Packages.bittensor
- python314Packages.bittensor-cli
- python314Packages.bittensor-cli.dist
- python314Packages.bittensor-drand
- python314Packages.bittensor-drand.dist
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist
- python314Packages.bittensor.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist
- python314Packages.msgpack-numpy-opentensor
- python314Packages.msgpack-numpy-opentensor.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.bittensor
- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
- python313Packages.bittensor.dist
- python314Packages.bittensor
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist
- python314Packages.bittensor.dist

  :white_check_mark: 20 packages built:

- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.bittensor-drand
- python313Packages.bittensor-drand.dist
- python313Packages.cyscale
- python313Packages.cyscale.dist
- python313Packages.msgpack-numpy-opentensor
- python313Packages.msgpack-numpy-opentensor.dist
- python313Packages.python-statemachine
- python313Packages.python-statemachine.dist
- python314Packages.async-substrate-interface
- python314Packages.async-substrate-interface.dist
- python314Packages.bittensor-drand
- python314Packages.bittensor-drand.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist
- python314Packages.msgpack-numpy-opentensor
- python314Packages.msgpack-numpy-opentensor.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---

Error logs: `x86_64-darwin`

python313Packages.bittensor-wallet
<pre>        w = Wallet(name=wallet_name, hotkey=wallet_hotkey, path=wallet_path)
&gt;       w.create_hotkey_from_uri(&quot;//test&quot;, use_password=False, overwrite=True)
E       KeyFileError: Generic error: Failed to create hotkey from uri: DirectoryCreation(&quot;Read-only file system (os error 30)&quot;)

tests/test_wallet.py:237: KeyFileError
=============================== warnings summary ===============================
../../../store/0k463v5gy4nzj4mxhhqjlvjdq6nrb554-python3.13-ansible-vault-rw-2.1.0/lib/python3.13/site-packages/ansible_vault/parsing.py:20
  /nix/store/0k463v5gy4nzj4mxhhqjlvjdq6nrb554-python3.13-ansible-vault-rw-2.1.0/lib/python3.13/site-packages/ansible_vault/parsing.py:20: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    from pkg_resources import parse_version

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_wallet.py::test_create_coldkey_from_uri - KeyFileError: Generic error: Failed to create coldkey from uri: Generic(&quot;Fa...
FAILED tests/test_wallet.py::test_hotkey_coldkey_from_uri - KeyFileError: Generic error: Failed to create hotkey from uri: DirectoryCre...
ERROR tests/test_keypair.py::test_keypair_type - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
======== 2 failed, 44 passed, 1 warning, 5 errors in 116.89s (0:01:56) =========</pre>

python314Packages.bittensor-wallet
<pre>        w = Wallet(name=wallet_name, hotkey=wallet_hotkey, path=wallet_path)
&gt;       w.create_hotkey_from_uri(&quot;//test&quot;, use_password=False, overwrite=True)
E       KeyFileError: Generic error: Failed to create hotkey from uri: DirectoryCreation(&quot;Read-only file system (os error 30)&quot;)

tests/test_wallet.py:237: KeyFileError
=============================== warnings summary ===============================
../../../store/jhkss30h5kd96npz5fx5mi81lrzhq2kj-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20
  /nix/store/jhkss30h5kd96npz5fx5mi81lrzhq2kj-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    from pkg_resources import parse_version

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_wallet.py::test_create_coldkey_from_uri - KeyFileError: Generic error: Failed to create coldkey from uri: Generic(&quot;Fa...
FAILED tests/test_wallet.py::test_hotkey_coldkey_from_uri - KeyFileError: Generic error: Failed to create hotkey from uri: DirectoryCre...
ERROR tests/test_keypair.py::test_keypair_type - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
======== 2 failed, 44 passed, 1 warning, 5 errors in 103.25s (0:01:43) =========</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- btcli (python313Packages.bittensor-cli)
- btcli.dist (python313Packages.bittensor-cli.dist)
- python313Packages.bittensor
- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
- python313Packages.bittensor.dist
- python314Packages.bittensor
- python314Packages.bittensor-cli
- python314Packages.bittensor-cli.dist
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist
- python314Packages.bittensor.dist

  :white_check_mark: 20 packages built:

- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.bittensor-drand
- python313Packages.bittensor-drand.dist
- python313Packages.cyscale
- python313Packages.cyscale.dist
- python313Packages.msgpack-numpy-opentensor
- python313Packages.msgpack-numpy-opentensor.dist
- python313Packages.python-statemachine
- python313Packages.python-statemachine.dist
- python314Packages.async-substrate-interface
- python314Packages.async-substrate-interface.dist
- python314Packages.bittensor-drand
- python314Packages.bittensor-drand.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist
- python314Packages.msgpack-numpy-opentensor
- python314Packages.msgpack-numpy-opentensor.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---

Error logs: `aarch64-darwin`

python313Packages.bittensor-wallet
<pre>        w = Wallet(name=wallet_name, hotkey=wallet_hotkey, path=wallet_path)
&gt;       w.create_hotkey_from_uri(&quot;//test&quot;, use_password=False, overwrite=True)
E       KeyFileError: Generic error: Failed to create hotkey from uri: DirectoryCreation(&quot;Read-only file system (os error 30)&quot;)

tests/test_wallet.py:237: KeyFileError
=============================== warnings summary ===============================
../../../store/fm6v2464djsrhxq1l2qvwiplip975sqv-python3.13-ansible-vault-rw-2.1.0/lib/python3.13/site-packages/ansible_vault/parsing.py:20
  /nix/store/fm6v2464djsrhxq1l2qvwiplip975sqv-python3.13-ansible-vault-rw-2.1.0/lib/python3.13/site-packages/ansible_vault/parsing.py:20: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    from pkg_resources import parse_version

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_wallet.py::test_create_coldkey_from_uri - KeyFileError: Generic error: Failed to create coldkey from uri: Generic(&quot;Fa...
FAILED tests/test_wallet.py::test_hotkey_coldkey_from_uri - KeyFileError: Generic error: Failed to create hotkey from uri: DirectoryCre...
ERROR tests/test_keypair.py::test_keypair_type - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
======== 2 failed, 44 passed, 1 warning, 5 errors in 117.08s (0:01:57) =========</pre>

python314Packages.bittensor-wallet
<pre>        w = Wallet(name=wallet_name, hotkey=wallet_hotkey, path=wallet_path)
&gt;       w.create_hotkey_from_uri(&quot;//test&quot;, use_password=False, overwrite=True)
E       KeyFileError: Generic error: Failed to create hotkey from uri: DirectoryCreation(&quot;Read-only file system (os error 30)&quot;)

tests/test_wallet.py:237: KeyFileError
=============================== warnings summary ===============================
../../../store/kmjdzwhi0laspgkml3sm4pgi2r2vsrmn-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20
  /nix/store/kmjdzwhi0laspgkml3sm4pgi2r2vsrmn-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    from pkg_resources import parse_version

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_wallet.py::test_create_coldkey_from_uri - KeyFileError: Generic error: Failed to create coldkey from uri: Generic(&quot;Fa...
FAILED tests/test_wallet.py::test_hotkey_coldkey_from_uri - KeyFileError: Generic error: Failed to create hotkey from uri: DirectoryCre...
ERROR tests/test_keypair.py::test_keypair_type - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
========= 2 failed, 44 passed, 1 warning, 5 errors in 92.72s (0:01:32) =========</pre>
