From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bittensor: init at 10.5.0
Date: Thu, 07 May 2026 20:01:54 +0000
Message-ID: <517497.c4400635806@nixpkgs.nixlore.dev>
In-Reply-To: <517497@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497#issuecomment-4400635806
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517497`
Commit: [`e8f22c88376f794cc040d180a3855b6273dc68b9`](https://github.com/NixOS/nixpkgs/commit/e8f22c88376f794cc040d180a3855b6273dc68b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8f22c88376f794cc040d180a3855b6273dc68b9..pull/517497/head))
Merge: [`e588a04aa5e90c98cf8278f616e0454070297e94`](https://github.com/NixOS/nixpkgs/commit/e588a04aa5e90c98cf8278f616e0454070297e94)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25516548527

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

  :x: 6 packages failed to build:

- python313Packages.bittensor
- python313Packages.bittensor.dist
- python314Packages.bittensor
- python314Packages.bittensor.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

  :white_check_mark: 22 packages built:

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

---

Error logs: `x86_64-darwin`

python313Packages.bittensor
<pre>  /nix/build/nix-6243-2619414668/source/tests/unit_tests/utils/test_liquidity_utils.py:86: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    value = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-6243-2619414668/source/tests/unit_tests/utils/test_liquidity_utils.py:110: ChainFeatureDisabledWarning: calculate_fees() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    result = calculate_fees(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-6243-2619414668/source/bittensor/utils/liquidity.py:174: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_tao_agg = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-6243-2619414668/source/bittensor/utils/liquidity.py:182: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_alpha_agg = get_fees_in_range(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_axon.py::test_threaded_fastapi - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host 127.0.0.1:8000 ssl:default [Operation not permitted]
= 1 failed, 1093 passed, 1 skipped, 4 deselected, 120 warnings in 358.01s (0:05:58) =
</pre>

python314Packages.python-statemachine
<pre>DEBUG    statemachine.engines.base:base.py:128 [SM] New event &#x27;done.invoke.loading.892fb398&#x27; put on the &#x27;external&#x27; queue
DEBUG    statemachine.engines.async_:async_.py:369 [SM] Processing loop started: loading
DEBUG    statemachine.engines.async_:async_.py:381 [SM] Macrostep 1: eventless/internal queue
DEBUG    statemachine.engines.async_:async_.py:415 [SM] Macrostep 1: external queue
DEBUG    statemachine.engines.async_:async_.py:432 [SM] macrostep 2: event=done.invoke.loading.892fb398
DEBUG    statemachine.engines.async_:async_.py:456 [SM] Enabled transitions: {transition done_invoke_loading done.invoke.loading from Loading to Ready}
DEBUG    statemachine.engines.async_:async_.py:277 [SM] macro:2 micro:1 transitions: [Transition(&#x27;Loading&#x27;, &#x27;Ready&#x27;, event=[Event(&#x27;done_invoke_loading&#x27;, delay=0, internal=False), Event(&#x27;done.invoke.loading&#x27;, delay=0, internal=False)], internal=False, initial=False)]
DEBUG    statemachine.engines.base:base.py:472 [SM] States to exit: {Loading}
DEBUG    statemachine.invoke:invoke.py:305 invoke cancel_for_state: loading
DEBUG    statemachine.invoke:invoke.py:483 invoke cancel: loading.892fb398
DEBUG    statemachine.engines.async_:async_.py:182 [SM] Exiting state: Loading
DEBUG    statemachine.engines.base:base.py:572 [SM] States to enter: {Ready}
DEBUG    statemachine.engines.async_:async_.py:237 [SM] Entering state: Ready
DEBUG    statemachine.engines.base:base.py:589 [SM] Reached final state: Ready
DEBUG    statemachine.invoke:invoke.py:316 invoke cancel_all: 1 active
DEBUG    statemachine.engines.async_:async_.py:497 [SM] Processing loop ended
DEBUG    statemachine.invoke:invoke.py:472 invoke loading.892fb398: completed (cancelled=True)
=========================== short test summary info ============================
FAILED tests/test_invoke.py::TestInvokeGroup::test_group_with_file_io[async] - AssertionError: assert &#x27;ready&#x27; in OrderedSet([&#x27;loading&#x27;])
===== 1 failed, 930 passed, 28 skipped, 11 deselected, 2 xfailed in 46.31s =====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- btcli (python313Packages.bittensor-cli)
- btcli.dist (python313Packages.bittensor-cli.dist)
- python313Packages.bittensor
- python313Packages.bittensor.dist
- python314Packages.bittensor
- python314Packages.bittensor.dist

  :white_check_mark: 26 packages built:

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
<pre>  /nix/build/nix-8026-1084754837/source/tests/unit_tests/utils/test_liquidity_utils.py:86: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    value = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-8026-1084754837/source/tests/unit_tests/utils/test_liquidity_utils.py:110: ChainFeatureDisabledWarning: calculate_fees() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    result = calculate_fees(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-8026-1084754837/source/bittensor/utils/liquidity.py:174: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_tao_agg = get_fees_in_range(

tests/unit_tests/utils/test_liquidity_utils.py::test_calculate_fees
  /nix/build/nix-8026-1084754837/source/bittensor/utils/liquidity.py:182: ChainFeatureDisabledWarning: get_fees_in_range() is deprecated. The chain has migrated from Uniswap V3 to PalSwap which uses a different fee calculation mechanism.
    fee_alpha_agg = get_fees_in_range(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_axon.py::test_threaded_fastapi - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host 127.0.0.1:8000 ssl:default [Operation not permitted]
= 1 failed, 1093 passed, 1 skipped, 4 deselected, 120 warnings in 194.72s (0:03:14) =
</pre>

python314Packages.bittensor
<pre>=========================== short test summary info ============================
FAILED tests/unit_tests/test_axon.py::test_threaded_fastapi - aiohttp.client_exceptions.ClientConnectorError: Cannot connect to host 127.0.0.1:8000 ssl:default [Operation not permitted]
FAILED tests/unit_tests/test_dendrite.py::test_dendrite_create_wallet - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
FAILED tests/unit_tests/test_dendrite.py::test_forward_many - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
FAILED tests/unit_tests/test_dendrite.py::test_pre_process_synapse - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_init - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_str - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_repr - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_close - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_garbage_collection - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_async_garbage_collection - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_aclose - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_dendrite__call__success_response - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_dendrite__call__handles_http_error_response - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[ClientConnectorError] - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[TimeoutError] - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[ClientResponseError] - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[GenericException] - KeyFileError: Generic error: Failed to open file: Failed to open file: Permission denied (os error 13).
= 4 failed, 1077 passed, 1 skipped, 4 deselected, 100 warnings, 13 errors in 104.78s (0:01:44) =
</pre>
