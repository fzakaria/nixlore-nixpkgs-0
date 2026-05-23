From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-notebook: fix build with pytest 9
Date: Sat, 23 May 2026 15:00:07 +0000
Message-ID: <523374.c4525741376@nixpkgs.nixlore.dev>
In-Reply-To: <523374@nixpkgs.nixlore.dev>
References: <523374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523374#issuecomment-4525741376
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523374`
Commit: [`3e11add280d2e7a1e90ef327e33e9603e21dea93`](https://github.com/NixOS/nixpkgs/commit/3e11add280d2e7a1e90ef327e33e9603e21dea93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e11add280d2e7a1e90ef327e33e9603e21dea93..pull/523374/head))
Merge: [`97816d40781ec2da485bd48e0c9cefb0996200c3`](https://github.com/NixOS/nixpkgs/commit/97816d40781ec2da485bd48e0c9cefb0996200c3)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26335686406

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.spsdk
- python313Packages.spsdk.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist

  :white_check_mark: 4 packages built:

- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python314Packages.pytest-notebook
- python314Packages.pytest-notebook.dist

---

Error logs: `x86_64-linux`

python313Packages.spsdk
<pre>Using pypaBuildPhase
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
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1czn33yqqbm90p6bfcjrmcp2cg9dw0bi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-spsdk-3.6.0: ERROR: pattern setuptools\&gt;=72.1\,\&lt;74 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>

python314Packages.spsdk
<pre>Using pypaBuildPhase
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
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1czn33yqqbm90p6bfcjrmcp2cg9dw0bi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.14-spsdk-3.6.0: ERROR: pattern setuptools\&gt;=72.1\,\&lt;74 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.spsdk
- python313Packages.spsdk.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist

  :white_check_mark: 4 packages built:

- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python314Packages.pytest-notebook
- python314Packages.pytest-notebook.dist

---

Error logs: `aarch64-linux`

python313Packages.spsdk
<pre>Using pypaBuildPhase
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
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1czn33yqqbm90p6bfcjrmcp2cg9dw0bi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-spsdk-3.6.0: ERROR: pattern setuptools\&gt;=72.1\,\&lt;74 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>

python314Packages.spsdk
<pre>Using pypaBuildPhase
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
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1czn33yqqbm90p6bfcjrmcp2cg9dw0bi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.14-spsdk-3.6.0: ERROR: pattern setuptools\&gt;=72.1\,\&lt;74 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.spsdk
- python313Packages.spsdk.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist

  :white_check_mark: 4 packages built:

- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python314Packages.pytest-notebook
- python314Packages.pytest-notebook.dist

---

Error logs: `x86_64-darwin`

python313Packages.spsdk
<pre>Using pypaBuildPhase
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
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1czn33yqqbm90p6bfcjrmcp2cg9dw0bi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-spsdk-3.6.0: ERROR: pattern setuptools\&gt;=72.1\,\&lt;74 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>

python314Packages.spsdk
<pre>Using pypaBuildPhase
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
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1czn33yqqbm90p6bfcjrmcp2cg9dw0bi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.14-spsdk-3.6.0: ERROR: pattern setuptools\&gt;=72.1\,\&lt;74 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.spsdk
- python313Packages.spsdk.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist

  :white_check_mark: 4 packages built:

- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python314Packages.pytest-notebook
- python314Packages.pytest-notebook.dist

---

Error logs: `aarch64-darwin`

python313Packages.spsdk
<pre>Using pypaBuildPhase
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
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1czn33yqqbm90p6bfcjrmcp2cg9dw0bi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-spsdk-3.6.0: ERROR: pattern setuptools\&gt;=72.1\,\&lt;74 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>

python314Packages.spsdk
<pre>Using pypaBuildPhase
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
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1czn33yqqbm90p6bfcjrmcp2cg9dw0bi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.14-spsdk-3.6.0: ERROR: pattern setuptools\&gt;=72.1\,\&lt;74 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>
