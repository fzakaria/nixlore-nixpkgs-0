From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.autoskope-client: init at 1.4.1
Date: Fri, 08 May 2026 17:44:18 +0000
Message-ID: <505167.c4408612739@nixpkgs.nixlore.dev>
In-Reply-To: <505167@nixpkgs.nixlore.dev>
References: <505167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505167#issuecomment-4408612739
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505167 --additional-package home-assistant.tests.components.autoskope`
Commit: `80b40916fb928e84f619d41f804a91ea2ced521b`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- home-assistant.tests.components.autoskope (tests.home-assistant-components.autoskope)
- python313Packages.autoskope-client
- python313Packages.autoskope-client.dist
- python314Packages.autoskope-client
- python314Packages.autoskope-client.dist

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- home-assistant.tests.components.autoskope (tests.home-assistant-components.autoskope)
- python313Packages.autoskope-client
- python313Packages.autoskope-client.dist
- python314Packages.autoskope-client
- python314Packages.autoskope-client.dist

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- home-assistant.tests.components.autoskope

  :x: 4 packages failed to build:

- python313Packages.autoskope-client
- python313Packages.autoskope-client.dist
- python314Packages.autoskope-client
- python314Packages.autoskope-client.dist

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- home-assistant.tests.components.autoskope

  :x: 4 packages failed to build:

- python313Packages.autoskope-client
- python313Packages.autoskope-client.dist
- python314Packages.autoskope-client
- python314Packages.autoskope-client.dist

---

Error logs: `x86_64-linux`

python313Packages.autoskope-client
<pre>Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: autoskope_client
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -m \&#x27;not integration\&#x27;
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.3.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collected 0 items

============================ no tests ran in 0.00s =============================
ERROR: file or directory not found: integration&#x27;
</pre>

python314Packages.autoskope-client
<pre>Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: autoskope_client
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -m \&#x27;not integration\&#x27;
============================= test session starts ==============================
platform linux -- Python 3.14.3, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.3.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collected 0 items

============================ no tests ran in 0.00s =============================
ERROR: file or directory not found: integration&#x27;
</pre>

---

Error logs: `aarch64-linux`

python313Packages.autoskope-client
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: autoskope_client
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -m \&#x27;not integration\&#x27;
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.3.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 0 items

============================ no tests ran in 0.00s =============================
ERROR: file or directory not found: integration&#x27;
</pre>

python314Packages.autoskope-client
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: autoskope_client
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -m \&#x27;not integration\&#x27;
============================= test session starts ==============================
platform linux -- Python 3.14.3, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.3.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 0 items

============================ no tests ran in 0.00s =============================
ERROR: file or directory not found: integration&#x27;
</pre>

---

Error logs: `x86_64-darwin`

python313Packages.autoskope-client
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: autoskope_client
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -m \&#x27;not integration\&#x27;
============================= test session starts ==============================
platform darwin -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-23677-3655953754/source
configfile: pyproject.toml
plugins: asyncio-1.3.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 0 items

============================ no tests ran in 0.00s =============================
ERROR: file or directory not found: integration&#x27;
</pre>

python314Packages.autoskope-client
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: autoskope_client
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -m \&#x27;not integration\&#x27;
============================= test session starts ==============================
platform darwin -- Python 3.14.3, pytest-9.0.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-24100-911380706/source
configfile: pyproject.toml
plugins: asyncio-1.3.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 0 items

============================ no tests ran in 0.00s =============================
ERROR: file or directory not found: integration&#x27;
</pre>

---

Error logs: `aarch64-darwin`

python313Packages.autoskope-client
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: autoskope_client
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -m \&#x27;not integration\&#x27;
============================= test session starts ==============================
platform darwin -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-23656-350075839/source
configfile: pyproject.toml
plugins: asyncio-1.3.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 0 items

============================ no tests ran in 0.00s =============================
ERROR: file or directory not found: integration&#x27;
</pre>

python314Packages.autoskope-client
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: autoskope_client
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -m \&#x27;not integration\&#x27;
============================= test session starts ==============================
platform darwin -- Python 3.14.3, pytest-9.0.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-24119-459198195/source
configfile: pyproject.toml
plugins: asyncio-1.3.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 0 items

============================ no tests ran in 0.00s =============================
ERROR: file or directory not found: integration&#x27;
</pre>
