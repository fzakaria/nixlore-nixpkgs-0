From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bittensor: init at 10.5.0
Date: Mon, 18 May 2026 20:44:16 +0000
Message-ID: <517497.c4482000305@nixpkgs.nixlore.dev>
In-Reply-To: <517497@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497#issuecomment-4482000305
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517497`
Commit: [`fdb0745d486154a9b2af8022c98089b06a27942c`](https://github.com/NixOS/nixpkgs/commit/fdb0745d486154a9b2af8022c98089b06a27942c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fdb0745d486154a9b2af8022c98089b06a27942c..pull/517497/head))
Merge: [`9c01fba5535ef0e36d6cfa47175d9ae9fa1e6d01`](https://github.com/NixOS/nixpkgs/commit/9c01fba5535ef0e36d6cfa47175d9ae9fa1e6d01)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/26056688308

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

  :x: 4 packages failed to build:

- python313Packages.bittensor
- python313Packages.bittensor.dist
- python314Packages.bittensor
- python314Packages.bittensor.dist

  :white_check_mark: 24 packages built:

- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.bittensor-drand
- python313Packages.bittensor-drand.dist
- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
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
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist
- python314Packages.msgpack-numpy-opentensor
- python314Packages.msgpack-numpy-opentensor.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---

Error logs: `x86_64-darwin`

python313Packages.bittensor
<pre>  /nix/build/nix-9019-1486183197/source/tests/unit_tests/utils/test_liquidity_utils.py:86: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    value = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-9019-1486183197/source/tests/unit_tests/utils/test_liquidity_utils.py:110: ChainFeatureDisabledWarning: calculate_fees() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    result = calculate_fees(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-9019-1486183197/source/bittensor/utils/liquidity.py:174: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_tao_agg = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-9019-1486183197/source/bittensor/utils/liquidity.py:182: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_alpha_agg = get_fees_in_range(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_axon.py::test_threaded_fastapi - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host 127.0.0.1:8000 ssl:default [Operation not permitted]
= 1 failed, 1093 passed, 1 skipped, 4 deselected, 120 warnings in 240.92s (0:04:00) =
</pre>

python314Packages.bittensor
<pre>  /nix/build/nix-9019-1486183198/source/tests/unit_tests/utils/test_liquidity_utils.py:86: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    value = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-9019-1486183198/source/tests/unit_tests/utils/test_liquidity_utils.py:110: ChainFeatureDisabledWarning: calculate_fees() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    result = calculate_fees(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-9019-1486183198/source/bittensor/utils/liquidity.py:174: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_tao_agg = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-9019-1486183198/source/bittensor/utils/liquidity.py:182: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_alpha_agg = get_fees_in_range(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_axon.py::test_threaded_fastapi - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host 127.0.0.1:8000 ssl:default [Operation not permitted]
= 1 failed, 1093 passed, 1 skipped, 4 deselected, 118 warnings in 115.81s (0:01:55) =
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.bittensor
- python313Packages.bittensor.dist
- python314Packages.bittensor
- python314Packages.bittensor.dist

  :white_check_mark: 28 packages built:

- btcli (python313Packages.bittensor-cli)
- btcli.dist (python313Packages.bittensor-cli.dist)
- python313Packages.async-substrate-interface
- python313Packages.async-substrate-interface.dist
- python313Packages.bittensor-drand
- python313Packages.bittensor-drand.dist
- python313Packages.bittensor-wallet
- python313Packages.bittensor-wallet.dist
- python313Packages.cyscale
- python313Packages.cyscale.dist
- python313Packages.msgpack-numpy-opentensor
- python313Packages.msgpack-numpy-opentensor.dist
- python313Packages.python-statemachine
- python313Packages.python-statemachine.dist
- python314Packages.async-substrate-interface
- python314Packages.async-substrate-interface.dist
- python314Packages.bittensor-cli
- python314Packages.bittensor-cli.dist
- python314Packages.bittensor-drand
- python314Packages.bittensor-drand.dist
- python314Packages.bittensor-wallet
- python314Packages.bittensor-wallet.dist
- python314Packages.cyscale
- python314Packages.cyscale.dist
- python314Packages.msgpack-numpy-opentensor
- python314Packages.msgpack-numpy-opentensor.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---

Error logs: `aarch64-darwin`

python313Packages.bittensor
<pre>  /nix/build/nix-18457-1168846247/source/tests/unit_tests/utils/test_liquidity_utils.py:86: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    value = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-18457-1168846247/source/tests/unit_tests/utils/test_liquidity_utils.py:110: ChainFeatureDisabledWarning: calculate_fees() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    result = calculate_fees(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-18457-1168846247/source/bittensor/utils/liquidity.py:174: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_tao_agg = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-18457-1168846247/source/bittensor/utils/liquidity.py:182: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_alpha_agg = get_fees_in_range(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_axon.py::test_threaded_fastapi - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host 127.0.0.1:8000 ssl:default [Operation not permitted]
= 1 failed, 1093 passed, 1 skipped, 4 deselected, 120 warnings in 110.98s (0:01:50) =
</pre>

python314Packages.bittensor
<pre>  /nix/build/nix-18457-1168846248/source/tests/unit_tests/utils/test_liquidity_utils.py:86: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    value = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-18457-1168846248/source/tests/unit_tests/utils/test_liquidity_utils.py:110: ChainFeatureDisabledWarning: calculate_fees() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    result = calculate_fees(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-18457-1168846248/source/bittensor/utils/liquidity.py:174: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_tao_agg = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-18457-1168846248/source/bittensor/utils/liquidity.py:182: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_alpha_agg = get_fees_in_range(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_axon.py::test_threaded_fastapi - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host 127.0.0.1:8000 ssl:default [Operation not permitted]
= 1 failed, 1093 passed, 1 skipped, 4 deselected, 118 warnings in 124.12s (0:02:04) =
</pre>
