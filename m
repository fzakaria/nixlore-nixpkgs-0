From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-statemachine: init at 3.0.0
Date: Mon, 04 May 2026 01:32:38 +0000
Message-ID: <516292.c4367712653@nixpkgs.nixlore.dev>
In-Reply-To: <516292@nixpkgs.nixlore.dev>
References: <516292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516292#issuecomment-4367712653
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516292`
Commit: [`b84d6ff29f7a1f1f1a8e170af6d02b614fe1aea8`](https://github.com/NixOS/nixpkgs/commit/b84d6ff29f7a1f1f1a8e170af6d02b614fe1aea8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b84d6ff29f7a1f1f1a8e170af6d02b614fe1aea8..pull/516292/head))
Merge: [`ad8a7f044cae8c39f0832951a9c7a7c6b5ad259d`](https://github.com/NixOS/nixpkgs/commit/ad8a7f044cae8c39f0832951a9c7a7c6b5ad259d)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25296586850

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-statemachine
- python313Packages.python-statemachine.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-statemachine
- python313Packages.python-statemachine.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.python-statemachine
- python313Packages.python-statemachine.dist
- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.python-statemachine
- python313Packages.python-statemachine.dist

  :white_check_mark: 2 packages built:

- python314Packages.python-statemachine
- python314Packages.python-statemachine.dist

---

Error logs: `aarch64-darwin`

python313Packages.python-statemachine
<pre>DEBUG    statemachine.engines.async_:async_.py:381 [SM] Macrostep 0: eventless/internal queue
DEBUG    statemachine.engines.async_:async_.py:415 [SM] Macrostep 0: external queue
DEBUG    statemachine.engines.async_:async_.py:432 [SM] macrostep 1: event=__initial__
DEBUG    statemachine.engines.base:base.py:572 [SM] States to enter: {Loading}
DEBUG    statemachine.engines.async_:async_.py:237 [SM] Entering state: Loading
DEBUG    statemachine.engines.async_:async_.py:381 [SM] Macrostep 1: eventless/internal queue
DEBUG    statemachine.invoke:invoke.py:434 invoke spawn async: loading.d9f9e64c on state loading
DEBUG    statemachine.invoke:invoke.py:434 invoke spawn async: loading.db4016bf on state loading
DEBUG    statemachine.engines.async_:async_.py:415 [SM] Macrostep 1: external queue
DEBUG    statemachine.engines.async_:async_.py:497 [SM] Processing loop ended
DEBUG    statemachine.engines.async_:async_.py:369 [SM] Processing loop started: loading
DEBUG    statemachine.engines.async_:async_.py:381 [SM] Macrostep 1: eventless/internal queue
DEBUG    statemachine.engines.async_:async_.py:415 [SM] Macrostep 1: external queue
DEBUG    statemachine.engines.async_:async_.py:497 [SM] Processing loop ended
---------------------------- Captured log teardown -----------------------------
DEBUG    statemachine.invoke:invoke.py:472 invoke loading.d9f9e64c: completed (cancelled=True)
DEBUG    statemachine.invoke:invoke.py:472 invoke loading.db4016bf: completed (cancelled=True)
=========================== short test summary info ============================
FAILED tests/test_contrib_timeout.py::TestTimeoutComposition::test_timeout_fires_before_slow_invoke[async] - AssertionError: assert &#x27;stuck&#x27; in OrderedSet([&#x27;loading&#x27;])
===== 1 failed, 932 passed, 28 skipped, 9 deselected, 2 xfailed in 28.06s ======</pre>
