From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cytoolz: 1.0.1 -> 1.1.0, adopt
Date: Thu, 29 Jan 2026 03:10:04 +0000
Message-ID: <484805.c3815192255@nixpkgs.nixlore.dev>
In-Reply-To: <484805@nixpkgs.nixlore.dev>
References: <484805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484805#issuecomment-3815192255
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484805`
Commit: `55f4b296c09ab08a2ddb006333b555d7c9b5792b`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python314Packages.eth-tester
- python314Packages.eth-tester.dist
- python314Packages.py-evm
- python314Packages.py-evm.dist
- python314Packages.slither-analyzer
- python314Packages.slither-analyzer.dist
- python314Packages.web3
- python314Packages.web3.dist

  :white_check_mark: 54 packages built:

- python313Packages.cytoolz
- python313Packages.cytoolz.dist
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
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.trie
- python313Packages.trie.dist
- python313Packages.web3
- python313Packages.web3.dist
- python314Packages.cytoolz
- python314Packages.cytoolz.dist
- python314Packages.eth-abi
- python314Packages.eth-abi.dist
- python314Packages.eth-account
- python314Packages.eth-account.dist
- python314Packages.eth-keyfile
- python314Packages.eth-keyfile.dist
- python314Packages.eth-keys
- python314Packages.eth-keys.dist
- python314Packages.eth-rlp
- python314Packages.eth-rlp.dist
- python314Packages.eth-utils
- python314Packages.eth-utils.dist
- python314Packages.hexbytes
- python314Packages.hexbytes.dist
- python314Packages.py-ecc
- python314Packages.py-ecc.dist
- python314Packages.rlp
- python314Packages.rlp.dist
- python314Packages.trie
- python314Packages.trie.dist

---

Error logs: `aarch64-darwin`

python314Packages.py-evm
<pre>1.85s call     tests/core/chain-object/test_gas_estimation.py::test_estimate_gas_on_full_block[MiningChain-MuirGlacierVM-186120]
1.84s call     tests/core/chain-object/test_gas_estimation.py::test_estimate_gas_on_full_block[MiningChain-BerlinVM-186120]
1.84s call     tests/core/chain-object/test_gas_estimation.py::test_estimate_gas_on_full_block[MiningChain-LondonVM-186120]
1.18s call     tests/database/test_eth1_chaindb.py::test_chaindb_persist_unexecuted_block[Chain-MiningChain-FrontierVM-True]
1.18s call     tests/database/test_eth1_chaindb.py::test_chaindb_persist_unexecuted_block[Chain-MiningChain-TangerineWhistleVM-False]
=========================== short test summary info ============================
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[FrontierVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[MainnetHomesteadVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[TangerineWhistleVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[SpuriousDragonVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[ByzantiumVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[PetersburgVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[IstanbulVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[MuirGlacierVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[BerlinVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[LondonVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[ArrowGlacierVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[GrayGlacierVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
FAILED tests/core/opcodes/test_opcodes.py::test_selfdestruct_does_not_issue_deprecation_warning_pre_shanghai[ParisVM] - DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
== 13 failed, 4643 passed, 363 skipped, 52 xfailed, 12712 warnings in 26.83s ===</pre>
