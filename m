From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snapcraft: 8.10.2 -> 8.11.2
Date: Wed, 27 Aug 2025 15:42:57 +0000
Message-ID: <437557.c3228731088@nixpkgs.nixlore.dev>
In-Reply-To: <437557@nixpkgs.nixlore.dev>
References: <437557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437557#issuecomment-3228731088
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437557`
Commit: `5062851858e637af70bdbbb33e8f3eea36ab3030`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- charmcraft
- charmcraft.dist
- python312Packages.craft-application
- python312Packages.craft-application.dist
- python312Packages.craft-archives
- python312Packages.craft-archives.dist
- python312Packages.craft-providers
- python312Packages.craft-providers.dist
- python313Packages.craft-application
- python313Packages.craft-application.dist
- python313Packages.craft-archives
- python313Packages.craft-archives.dist
- python313Packages.craft-providers
- python313Packages.craft-providers.dist
- rockcraft
- rockcraft.dist
- snapcraft
- snapcraft.dist

  :white_check_mark: 8 packages built:

- python312Packages.craft-grammar
- python312Packages.craft-grammar.dist
- python312Packages.craft-parts
- python312Packages.craft-parts.dist
- python313Packages.craft-grammar
- python313Packages.craft-grammar.dist
- python313Packages.craft-parts
- python313Packages.craft-parts.dist

---

Error logs: `x86_64-linux`

python312Packages.craft-archives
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/n30zvyi70nfazq2pqgzvl76m0pj1s6gi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation python3.12-craft-archives-2.2.0: ERROR: pattern setuptools==67.7.2 doesn't match anything in file 'pyproject.toml'</pre>

python312Packages.craft-providers
<pre>Sourcing python-runtime-deps-check-hook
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6r52mb47vipvmzqn8y9ww4ad70zmzxiw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/yqq61j2cl0lgzsv4az1miz58k6wz8ysi-inject-snaps.patch
patching file craft_providers/base.py
substituteStream() in derivation python3.12-craft-providers-3.0.0: ERROR: pattern setuptools==75.9.1 doesn't match anything in file 'pyproject.toml'</pre>

python313Packages.craft-archives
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/n30zvyi70nfazq2pqgzvl76m0pj1s6gi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation python3.13-craft-archives-2.2.0: ERROR: pattern setuptools==67.7.2 doesn't match anything in file 'pyproject.toml'</pre>

python313Packages.craft-providers
<pre>Sourcing python-runtime-deps-check-hook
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6r52mb47vipvmzqn8y9ww4ad70zmzxiw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/yqq61j2cl0lgzsv4az1miz58k6wz8ysi-inject-snaps.patch
patching file craft_providers/base.py
substituteStream() in derivation python3.13-craft-providers-3.0.0: ERROR: pattern setuptools==75.9.1 doesn't match anything in file 'pyproject.toml'</pre>
