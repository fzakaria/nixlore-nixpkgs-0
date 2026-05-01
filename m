From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bittorrent-wallet: init at 4.0.1
Date: Fri, 01 May 2026 11:25:58 +0000
Message-ID: <514657.c4359067517@nixpkgs.nixlore.dev>
In-Reply-To: <514657@nixpkgs.nixlore.dev>
References: <514657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514657#issuecomment-4359067517
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514657`
Commit: [`f0791d1b94dbe4f4870b7e7aadea7a268059e06e`](https://github.com/NixOS/nixpkgs/commit/f0791d1b94dbe4f4870b7e7aadea7a268059e06e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0791d1b94dbe4f4870b7e7aadea7a268059e06e..pull/514657/head))
Merge: [`6211b757f1c0d250de02059632ec2f8ec9f867ef`](https://github.com/NixOS/nixpkgs/commit/6211b757f1c0d250de02059632ec2f8ec9f867ef)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25211888902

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
<pre>    @pytest.fixture
    def mock_wallet():
        wallet = Wallet(
            name=f&quot;mock-{str(time.time())}&quot;,
            hotkey=f&quot;mock-{str(time.time())}&quot;,
            path=&quot;/tmp/tests_wallets/do_not_use&quot;,
        )
&gt;       wallet.create_new_coldkey(use_password=False, overwrite=True, suppress=True)
E       KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Generic(&quot;Failed to create directory: Permission denied (os error 13)&quot;))

tests/test_keypair.py:13: KeyFileError
=============================== warnings summary ===============================
../../../store/0pcnw68yhmp3l1kx2kiv6880v8jyf1qr-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20
  /nix/store/0pcnw68yhmp3l1kx2kiv6880v8jyf1qr-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    from pkg_resources import parse_version

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_keypair.py::test_keypair_type - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
============== 50 passed, 1 warning, 1 error in 94.89s (0:01:34) ===============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist

  :white_check_mark: 2 packages built:

- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist

---

Error logs: `aarch64-darwin`

python314Packages.bittensor-wallet
<pre>    @pytest.fixture
    def mock_wallet():
        wallet = Wallet(
            name=f&quot;mock-{str(time.time())}&quot;,
            hotkey=f&quot;mock-{str(time.time())}&quot;,
            path=&quot;/tmp/tests_wallets/do_not_use&quot;,
        )
&gt;       wallet.create_new_coldkey(use_password=False, overwrite=True, suppress=True)
E       KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Generic(&quot;Failed to create directory: Permission denied (os error 13)&quot;))

tests/test_keypair.py:13: KeyFileError
=============================== warnings summary ===============================
../../../store/brybwjjq6kdfma01f28qp6ncmma6dyjk-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20
  /nix/store/brybwjjq6kdfma01f28qp6ncmma6dyjk-python3.14-ansible-vault-rw-2.1.0/lib/python3.14/site-packages/ansible_vault/parsing.py:20: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    from pkg_resources import parse_version

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_keypair.py::test_keypair_type - KeyFileError: Generic error: Failed to create new coldkey: KeyFileError(Gen...
=================== 50 passed, 1 warning, 1 error in 48.09s ====================</pre>
