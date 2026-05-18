From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bittorrent-wallet: init at 4.0.1
Date: Mon, 18 May 2026 18:01:26 +0000
Message-ID: <514657.c4480436072@nixpkgs.nixlore.dev>
In-Reply-To: <514657@nixpkgs.nixlore.dev>
References: <514657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514657#issuecomment-4480436072
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514657`
Commit: [`a4a761789881d6c0672593838c7e3b6eb28246bf`](https://github.com/NixOS/nixpkgs/commit/a4a761789881d6c0672593838c7e3b6eb28246bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4a761789881d6c0672593838c7e3b6eb28246bf..pull/514657/head))
Merge: [`784675c4511f3ef33d6eb4c4231b098f5574b750`](https://github.com/NixOS/nixpkgs/commit/784675c4511f3ef33d6eb4c4231b098f5574b750)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/26048785638

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist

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
======== 2 failed, 44 passed, 1 warning, 5 errors in 128.03s (0:02:08) =========</pre>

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
======== 2 failed, 44 passed, 1 warning, 5 errors in 127.96s (0:02:07) =========</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist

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
============== 2 failed, 44 passed, 1 warning, 5 errors in 57.80s ==============</pre>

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
============== 2 failed, 44 passed, 1 warning, 5 errors in 58.64s ==============</pre>
