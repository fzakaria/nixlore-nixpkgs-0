From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bittensor: init at 10.5.0
Date: Thu, 07 May 2026 23:33:49 +0000
Message-ID: <517497.c4401926203@nixpkgs.nixlore.dev>
In-Reply-To: <517497@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497#issuecomment-4401926203
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517497`
Commit: [`ee825b320d7a09306b80a55e3ef816bd09f2eda2`](https://github.com/NixOS/nixpkgs/commit/ee825b320d7a09306b80a55e3ef816bd09f2eda2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee825b320d7a09306b80a55e3ef816bd09f2eda2..pull/517497/head))
Merge: [`5eff41f18e542fd30ce5b5487a21c2f915630936`](https://github.com/NixOS/nixpkgs/commit/5eff41f18e542fd30ce5b5487a21c2f915630936)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25525952753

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
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_dendrite.py::test_dendrite_create_wallet - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
FAILED tests/unit_tests/test_dendrite.py::test_forward_many - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
FAILED tests/unit_tests/test_dendrite.py::test_pre_process_synapse - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_init - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_str - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_repr - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_close - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_garbage_collection - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_async_garbage_collection - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_aclose - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_dendrite__call__success_response - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_dendrite__call__handles_http_error_response - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[ClientConnectorError] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[TimeoutError] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[ClientResponseError] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[GenericException] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
= 3 failed, 1077 passed, 1 skipped, 5 deselected, 97 warnings, 13 errors in 313.31s (0:05:13) =
</pre>

python314Packages.bittensor
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_dendrite.py::test_dendrite_create_wallet - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
FAILED tests/unit_tests/test_dendrite.py::test_forward_many - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
FAILED tests/unit_tests/test_dendrite.py::test_pre_process_synapse - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_init - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_str - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_repr - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_close - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_garbage_collection - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_async_garbage_collection - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_aclose - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_dendrite__call__success_response - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_dendrite__call__handles_http_error_response - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[ClientConnectorError] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[TimeoutError] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[ClientResponseError] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[GenericException] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
= 3 failed, 1077 passed, 1 skipped, 5 deselected, 97 warnings, 13 errors in 104.60s (0:01:44) =
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.bittensor
- python313Packages.bittensor.dist
- python314Packages.bittensor
- python314Packages.bittensor.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

  :white_check_mark: 26 packages built:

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

---

Error logs: `aarch64-darwin`

python313Packages.bittensor
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_dendrite.py::test_dendrite_create_wallet - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
FAILED tests/unit_tests/test_dendrite.py::test_forward_many - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
FAILED tests/unit_tests/test_dendrite.py::test_pre_process_synapse - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_init - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_str - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_repr - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_close - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_garbage_collection - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_async_garbage_collection - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_aclose - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_dendrite__call__success_response - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_dendrite__call__handles_http_error_response - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[ClientConnectorError] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[TimeoutError] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[ClientResponseError] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
ERROR tests/unit_tests/test_dendrite.py::test_process_error_message[GenericException] - KeyFileError: Generic error: Failed to create directory: Operation not permitted (os error 1)
= 3 failed, 1077 passed, 1 skipped, 5 deselected, 97 warnings, 13 errors in 131.15s (0:02:11) =
</pre>

python314Packages.python-statemachine
<pre>DEBUG    statemachine.engines.base:base.py:128 [ParentMachine] New event &#x27;done.invoke.loading.f53deecb&#x27; put on the &#x27;external&#x27; queue
DEBUG    statemachine.invoke:invoke.py:403 invoke loading.f53deecb: completed (cancelled=False)
DEBUG    statemachine.engines.sync:sync.py:133 [ParentMachine] Macrostep 0: external queue
DEBUG    statemachine.engines.sync:sync.py:150 [ParentMachine] macrostep 1: event=done.invoke.loading.f53deecb
DEBUG    statemachine.engines.sync:sync.py:161 [ParentMachine] Enabled transitions: {transition done_invoke_loading done.invoke.loading from Loading to Ready}
DEBUG    statemachine.engines.base:base.py:385 [ParentMachine] macro:1 micro:1 transitions: [Transition(&#x27;Loading&#x27;, &#x27;Ready&#x27;, event=[Event(&#x27;done_invoke_loading&#x27;, delay=0, internal=False), Event(&#x27;done.invoke.loading&#x27;, delay=0, internal=False)], internal=False, initial=False)]
DEBUG    statemachine.engines.base:base.py:472 [ParentMachine] States to exit: {Loading}
DEBUG    statemachine.invoke:invoke.py:305 invoke cancel_for_state: loading
DEBUG    statemachine.invoke:invoke.py:483 invoke cancel: loading.f53deecb
DEBUG    statemachine.invoke:invoke.py:54 invoke: stopping child machine ChildMachine
DEBUG    statemachine.invoke:invoke.py:316 invoke cancel_all: 0 active
DEBUG    statemachine.engines.base:base.py:515 [ParentMachine] Exiting state: Loading
DEBUG    statemachine.engines.base:base.py:572 [ParentMachine] States to enter: {Ready}
DEBUG    statemachine.engines.base:base.py:668 [ParentMachine] Entering state: Ready
DEBUG    statemachine.engines.base:base.py:589 [ParentMachine] Reached final state: Ready
DEBUG    statemachine.invoke:invoke.py:316 invoke cancel_all: 1 active
DEBUG    statemachine.engines.sync:sync.py:180 [ParentMachine] Processing loop ended
=========================== short test summary info ============================
FAILED docs/invoke.md::invoke.md
===== 1 failed, 922 passed, 28 skipped, 19 deselected, 2 xfailed in 56.92s =====</pre>
