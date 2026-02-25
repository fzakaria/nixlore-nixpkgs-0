From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gpytorch: fix build
Date: Wed, 25 Feb 2026 16:21:13 +0000
Message-ID: <493846.c3960431311@nixpkgs.nixlore.dev>
In-Reply-To: <493846@nixpkgs.nixlore.dev>
References: <493846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493846#issuecomment-3960431311
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493846`
Commit: `21d3a88769ddee6ff284b5e7904f28f38c974399`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist

  :white_check_mark: 8 packages built:

- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python314Packages.botorch
- python314Packages.botorch.dist
- python314Packages.gpytorch
- python314Packages.gpytorch.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist

  :white_check_mark: 8 packages built:

- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python314Packages.botorch
- python314Packages.botorch.dist
- python314Packages.gpytorch
- python314Packages.gpytorch.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.ax-platform
- python313Packages.ax-platform.dist

  :white_check_mark: 8 packages built:

- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python314Packages.botorch
- python314Packages.botorch.dist
- python314Packages.gpytorch
- python314Packages.gpytorch.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist

  :white_check_mark: 8 packages built:

- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python314Packages.botorch
- python314Packages.botorch.dist
- python314Packages.gpytorch
- python314Packages.gpytorch.dist

---

Error logs: `x86_64-linux`

python313Packages.syne-tune
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5s62z346b98ga92a2v9ryrp79k7dw1r7-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tst/util_test.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substitute(): ERROR: file &#x27;syne_tune/optimizer/schedulers/synchronous/hyperband.py&#x27; does not exist</pre>

---

Error logs: `aarch64-linux`

python313Packages.syne-tune
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/5s62z346b98ga92a2v9ryrp79k7dw1r7-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tst/util_test.py&quot;
Running phase: patchPhase
substitute(): ERROR: file &#x27;syne_tune/optimizer/schedulers/synchronous/hyperband.py&#x27; does not exist</pre>

---

Error logs: `aarch64-darwin`

python313Packages.syne-tune
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/5s62z346b98ga92a2v9ryrp79k7dw1r7-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tst/util_test.py&quot;
Running phase: patchPhase
substitute(): ERROR: file &#x27;syne_tune/optimizer/schedulers/synchronous/hyperband.py&#x27; does not exist</pre>
