From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update many Ethereum Python packages (common fixes)
Date: Sun, 20 Jul 2025 09:57:55 +0000
Message-ID: <426863.c3094407802@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863#issuecomment-3094407802
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426863`
Commit: `5517f12d47e611b861f46b85477be4503e7acc5b`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.py-eth-sig-utils
- python312Packages.py-eth-sig-utils.dist
- python313Packages.py-eth-sig-utils
- python313Packages.py-eth-sig-utils.dist

  :x: 8 packages failed to build:

- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.web3
- python312Packages.web3.dist

  :white_check_mark: 53 packages built:

- echidna
- python312Packages.eth-abi
- python312Packages.eth-abi.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-rlp
- python312Packages.eth-rlp.dist
- python312Packages.eth-typing
- python312Packages.eth-typing.dist
- python312Packages.eth-utils
- python312Packages.eth-utils.dist
- python312Packages.hexbytes
- python312Packages.hexbytes.dist
- python312Packages.py-ecc
- python312Packages.py-ecc.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- python312Packages.rlp
- python312Packages.rlp.dist
- python312Packages.trie
- python312Packages.trie.dist
- python313Packages.eth-abi
- python313Packages.eth-abi.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-rlp
- python313Packages.eth-rlp.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.eth-typing
- python313Packages.eth-typing.dist
- python313Packages.eth-utils
- python313Packages.eth-utils.dist
- python313Packages.hexbytes
- python313Packages.hexbytes.dist
- python313Packages.py-ecc
- python313Packages.py-ecc.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- python313Packages.rlp
- python313Packages.rlp.dist
- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.trie
- python313Packages.trie.dist
- python313Packages.web3
- python313Packages.web3.dist

---

Error logs: `aarch64-darwin`

python312Packages.eth-account
<pre>num_words  = 12

tests/core/test_mnemonic.py:142: AssertionError
============================= slowest 10 durations =============================
69.05s call     tests/core/test_blob_transactions.py::test_blob_transaction_calculation_with_nonzero_blob
62.70s call     tests/core/test_blob_transactions.py::test_sign_blob_transaction_with_zero_blob_and_compare_with_tx_from_bytes
9.83s call     tests/core/test_blob_transactions.py::test_blobs_commitments_proofs_and_hashes_from_blobs
5.73s call     tests/core/test_accounts.py::test_sign_message_against_sign_hash_as_text
4.72s call     tests/core/test_blob_transactions.py::test_validation_when_blobs_are_present_with_incorrect_versioned_hashes_in_tx_dict
2.99s call     tests/core/test_accounts.py::test_eth_account_encrypt[instance-hex_str]
2.97s call     tests/core/test_accounts.py::test_eth_account_prepared_encrypt[instance-hex_str]
2.62s call     tests/core/test_accounts.py::test_sign_message_against_sign_hash_as_bytes
2.60s call     tests/core/test_accounts.py::test_eth_account_encrypt[class-hex_str]
2.56s call     tests/core/test_accounts.py::test_eth_account_prepared_encrypt[class-hex_str]
=========================== short test summary info ============================
FAILED tests/core/test_mnemonic.py::test_generation_with_string[12-chinese_traditional] - AssertionError: assert <Language.CHINESE_SIMPLIFIED: 'chinese_simplified'> == <Language.CHINESE_TRADITIONAL: 'chinese_traditional'>
 +  where <Language.CHINESE_SIMPLIFIED: 'chinese_simplified'> = detect_language('急 慢 口 旁 似 柬 姿 石 播 浸 同 性')
 +    where detect_language = Mnemonic.detect_language
 +  and   <Language.CHINESE_TRADITIONAL: 'chinese_traditional'> = Language('chinese_traditional')
================== 1 failed, 596 passed in 151.91s (0:02:31) ===================</pre>
