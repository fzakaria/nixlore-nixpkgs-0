From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.argparse-addons: migrate to pyproject
Date: Fri, 05 Jun 2026 04:55:50 +0000
Message-ID: <528217.c4628335997@nixpkgs.nixlore.dev>
In-Reply-To: <528217@nixpkgs.nixlore.dev>
References: <528217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528217#issuecomment-4628335997
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528217`
Commit: [`7a76dc6eaff77414af77ec0ae9520c1df69c1090`](https://github.com/NixOS/nixpkgs/commit/7a76dc6eaff77414af77ec0ae9520c1df69c1090) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a76dc6eaff77414af77ec0ae9520c1df69c1090..pull/528217/head))
Merge: [`7990e4f60df7f6bab5c633ffb7c44f563f63a3a8`](https://github.com/NixOS/nixpkgs/commit/7990e4f60df7f6bab5c633ffb7c44f563f63a3a8)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26996004388

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.spsdk
- python313Packages.spsdk.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist

  :white_check_mark: 12 packages built:

- python313Packages.argparse-addons
- python313Packages.argparse-addons.dist
- python313Packages.bincopy
- python313Packages.bincopy.dist
- python313Packages.cantools
- python313Packages.cantools.dist
- python314Packages.argparse-addons
- python314Packages.argparse-addons.dist
- python314Packages.bincopy
- python314Packages.bincopy.dist
- python314Packages.cantools
- python314Packages.cantools.dist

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

  :white_check_mark: 12 packages built:

- python313Packages.argparse-addons
- python313Packages.argparse-addons.dist
- python313Packages.bincopy
- python313Packages.bincopy.dist
- python313Packages.cantools
- python313Packages.cantools.dist
- python314Packages.argparse-addons
- python314Packages.argparse-addons.dist
- python314Packages.bincopy
- python314Packages.bincopy.dist
- python314Packages.cantools
- python314Packages.cantools.dist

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

  :white_check_mark: 8 packages built:

- python313Packages.argparse-addons
- python313Packages.argparse-addons.dist
- python313Packages.bincopy
- python313Packages.bincopy.dist
- python314Packages.argparse-addons
- python314Packages.argparse-addons.dist
- python314Packages.bincopy
- python314Packages.bincopy.dist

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

  :white_check_mark: 8 packages built:

- python313Packages.argparse-addons
- python313Packages.argparse-addons.dist
- python313Packages.bincopy
- python313Packages.bincopy.dist
- python314Packages.argparse-addons
- python314Packages.argparse-addons.dist
- python314Packages.bincopy
- python314Packages.bincopy.dist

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
