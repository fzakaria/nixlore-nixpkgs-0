From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bittorrent-wallet: init at 4.0.1
Date: Thu, 30 Apr 2026 20:46:18 +0000
Message-ID: <514657.c4356037477@nixpkgs.nixlore.dev>
In-Reply-To: <514657@nixpkgs.nixlore.dev>
References: <514657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514657#issuecomment-4356037477
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514657`
Commit: [`061b4c6412714ea654a193bd42c82f6afef2620e`](https://github.com/NixOS/nixpkgs/commit/061b4c6412714ea654a193bd42c82f6afef2620e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/061b4c6412714ea654a193bd42c82f6afef2620e..pull/514657/head))
Merge: [`a7566e25440fff386699fd7e567e71b3f4fcd2eb`](https://github.com/NixOS/nixpkgs/commit/a7566e25440fff386699fd7e567e71b3f4fcd2eb)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25186913665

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

  :x: 2 packages failed to build:

- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist

  :white_check_mark: 2 packages built:

- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist

---

Error logs: `x86_64-darwin`

python314Packages.bittensor-wallet
<pre>        w = Wallet(name=wallet_name, hotkey=wallet_hotkey, path=wallet_path)
&gt;       w.create_hotkey_from_uri(&quot;//test&quot;, use_password=False, overwrite=True)
E       KeyFileError: Generic error: Failed to create hotkey from uri: FileOpen(&quot;Failed to open file: Permission denied (os error 13).&quot;)

tests/test_wallet.py:237: KeyFileError
=============================== warnings summary ===============================
../../../store/0pcnw68yhmp3l1kx2kiv6880v8jyf1qr-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20
  /nix/store/0pcnw68yhmp3l1kx2kiv6880v8jyf1qr-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    from pkg_resources import parse_version

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_wallet.py::test_create_coldkey_from_uri - KeyFileError: Generic error: Failed to create coldkey from uri: Generic(&quot;Fa...
FAILED tests/test_wallet.py::test_hotkey_coldkey_from_uri - KeyFileError: Generic error: Failed to create hotkey from uri: FileOpen(&quot;Fa...
ERROR tests/test_keypair.py::test_keypair_type - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
======== 2 failed, 44 passed, 1 warning, 5 errors in 140.76s (0:02:20) =========</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist

  :white_check_mark: 2 packages built:

- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist

---

Error logs: `aarch64-darwin`

python313Packages.bittensor-wallet
<pre>        w = Wallet(name=wallet_name, hotkey=wallet_hotkey, path=wallet_path)
&gt;       w.create_hotkey_from_uri(&quot;//test&quot;, use_password=False, overwrite=True)
E       KeyFileError: Generic error: Failed to create hotkey from uri: FileOpen(&quot;Failed to open file: Permission denied (os error 13).&quot;)

tests/test_wallet.py:237: KeyFileError
=============================== warnings summary ===============================
../../../store/giwaklf5gg1hqrqlzh3a2db4qbpfx6pz-python3.13-ansible-vault-rw-2.1.0/lib/python3.13/site-packages/ansible_vault/parsing.py:20
  /nix/store/giwaklf5gg1hqrqlzh3a2db4qbpfx6pz-python3.13-ansible-vault-rw-2.1.0/lib/python3.13/site-packages/ansible_vault/parsing.py:20: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    from pkg_resources import parse_version

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_wallet.py::test_create_coldkey_from_uri - KeyFileError: Generic error: Failed to create coldkey from uri: Generic(&quot;Fa...
FAILED tests/test_wallet.py::test_hotkey_coldkey_from_uri - KeyFileError: Generic error: Failed to create hotkey from uri: FileOpen(&quot;Fa...
ERROR tests/test_keypair.py::test_keypair_type - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkey - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_coldkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
ERROR tests/test_wallet.py::test_unlock_hotkeypub - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
============== 2 failed, 44 passed, 1 warning, 5 errors in 48.82s ==============</pre>
