From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyportainer: 1.0.41 -> 1.0.42
Date: Mon, 20 Jul 2026 22:54:31 +0000
Message-ID: <543673.c5028045367@nixpkgs.nixlore.dev>
In-Reply-To: <543673@nixpkgs.nixlore.dev>
References: <543673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543673#issuecomment-5028045367
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543673`
Commit: `a311299a22a611990bd9523b42ed3c7feb916f4d`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.pyportainer
- python314Packages.pyportainer
- tests.home-assistant-components.portainer

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.pyportainer
- python314Packages.pyportainer
- tests.home-assistant-components.portainer

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.pyportainer
- python314Packages.pyportainer

---

python313Packages.pyportainer
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pyproject-version-patch-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yfhnlr1l68wf2c759fnbh1xyj9r8c28w-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing pyprojectVersionPatchPhase
The version in pyproject.toml already matches the derivation&#x27;s version. Remove pyprojectVersionPatchHook.</pre>

---

python313Packages.pyportainer
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pyproject-version-patch-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/yfhnlr1l68wf2c759fnbh1xyj9r8c28w-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Executing pyprojectVersionPatchPhase
The version in pyproject.toml already matches the derivation&#x27;s version. Remove pyprojectVersionPatchHook.</pre>

---

python313Packages.pyportainer
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pyproject-version-patch-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/yfhnlr1l68wf2c759fnbh1xyj9r8c28w-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Executing pyprojectVersionPatchPhase
The version in pyproject.toml already matches the derivation&#x27;s version. Remove pyprojectVersionPatchHook.</pre>
