From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.reflex: 0.8.6 -> 0.8.7
Date: Mon, 25 Aug 2025 11:14:31 +0000
Message-ID: <436707.c3219852505@nixpkgs.nixlore.dev>
In-Reply-To: <436707@nixpkgs.nixlore.dev>
References: <436707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436707#issuecomment-3219852505
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436707 --extra-nixpkgs-config '{  }'`
Commit: `546a86917e5a53df2b504ba8e8e4a5accf1faba9`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- uv-sort
- uv-sort.dist

  :white_check_mark: 28 packages built:

- devpi-client
- devpi-client.dist
- python312Packages.getjump
- python312Packages.getjump.dist
- python312Packages.pypitoken
- python312Packages.pypitoken.dist
- python312Packages.reflex
- python312Packages.reflex-hosting-cli
- python312Packages.reflex-hosting-cli.dist
- python312Packages.reflex.dist
- python312Packages.returns
- python312Packages.returns.dist
- python312Packages.uv-dynamic-versioning
- python312Packages.uv-dynamic-versioning.dist
- python313Packages.getjump
- python313Packages.getjump.dist
- python313Packages.pypitoken
- python313Packages.pypitoken.dist
- python313Packages.reflex
- python313Packages.reflex-hosting-cli
- python313Packages.reflex-hosting-cli.dist
- python313Packages.reflex.dist
- python313Packages.returns
- python313Packages.returns.dist
- python313Packages.uv-dynamic-versioning
- python313Packages.uv-dynamic-versioning.dist
- vunnel
- vunnel.dist

---

Error logs: `x86_64-linux`

python312Packages.reflex-chakra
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
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/if0x0jp5hp48h5fx1l9js7vjhfwa3w31-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation python3.12-reflex-chakra-0.8.2: ERROR: pattern \,\ \"uv-dynamic-versioning\" doesn't match anything in file 'pyproject.toml'</pre>

python313Packages.reflex-chakra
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
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/if0x0jp5hp48h5fx1l9js7vjhfwa3w31-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation python3.13-reflex-chakra-0.8.2: ERROR: pattern \,\ \"uv-dynamic-versioning\" doesn't match anything in file 'pyproject.toml'</pre>

uv-sort
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built uv_sort-0.6.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for uv_sort-0.6.0-py3-none-any.whl
  - packaging~=24.1 not satisfied by version 25.0</pre>
