From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] azure-cli: 2.85.0 -> 2.86.0
Date: Sat, 23 May 2026 12:13:31 +0000
Message-ID: <520038.c4525304952@nixpkgs.nixlore.dev>
In-Reply-To: <520038@nixpkgs.nixlore.dev>
References: <520038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520038#issuecomment-4525304952
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520038`
Commit: [`880c1f077924b5b45a9a405d613ad5b821a9a1d3`](https://github.com/NixOS/nixpkgs/commit/880c1f077924b5b45a9a405d613ad5b821a9a1d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/880c1f077924b5b45a9a405d613ad5b821a9a1d3..pull/520038/head))
Merge: [`0be9bec6d4cc352f82fc019a12ddb6f143e06b95`](https://github.com/NixOS/nixpkgs/commit/0be9bec6d4cc352f82fc019a12ddb6f143e06b95)

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/26331543361

---
### `x86_64-linux`

  :x: 1 package failed to build:

- azure-cli-extensions.stack-hci-vm

  :white_check_mark: 28 packages built:

- aks-mcp-server
- azure-cli
- azure-cli-extensions.acrtransfer
- azure-cli-extensions.aks-preview
- azure-cli-extensions.azure-changesafety
- azure-cli-extensions.azure-firewall
- azure-cli-extensions.cdn
- azure-cli-extensions.databricks
- azure-cli-extensions.dataprotection
- azure-cli-extensions.fileshares
- azure-cli-extensions.fleet
- azure-cli-extensions.front-door
- azure-cli-extensions.horizondb
- azure-cli-extensions.maintenance
- azure-cli-extensions.managednetworkfabric
- azure-cli-extensions.monitor-pipeline-group
- azure-cli-extensions.planetarycomputer
- azure-cli-extensions.quantum
- azure-cli-extensions.relationship
- azure-cli-extensions.servicegroup
- azure-cli-extensions.sftp
- azure-cli-extensions.stream-analytics
- prowler
- python313Packages.azure-mgmt-cognitiveservices
- python313Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-cognitiveservices
- python314Packages.azure-mgmt-containerservice
- vscode-extensions.ms-azuretools.vscode-bicep

---

azure-cli-extensions.stack-hci-vm
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for stack_hci_vm-1.14.5-py3-none-any.whl
  - kubernetes not installed
  - websocket-client not installed
  - pyyaml not installed</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- azure-cli-extensions.stack-hci-vm

  :white_check_mark: 27 packages built:

- aks-mcp-server
- azure-cli
- azure-cli-extensions.acrtransfer
- azure-cli-extensions.aks-preview
- azure-cli-extensions.azure-changesafety
- azure-cli-extensions.azure-firewall
- azure-cli-extensions.cdn
- azure-cli-extensions.databricks
- azure-cli-extensions.dataprotection
- azure-cli-extensions.fileshares
- azure-cli-extensions.fleet
- azure-cli-extensions.front-door
- azure-cli-extensions.horizondb
- azure-cli-extensions.maintenance
- azure-cli-extensions.managednetworkfabric
- azure-cli-extensions.monitor-pipeline-group
- azure-cli-extensions.planetarycomputer
- azure-cli-extensions.quantum
- azure-cli-extensions.relationship
- azure-cli-extensions.servicegroup
- azure-cli-extensions.sftp
- azure-cli-extensions.stream-analytics
- prowler
- python313Packages.azure-mgmt-cognitiveservices
- python313Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-cognitiveservices
- python314Packages.azure-mgmt-containerservice

---

azure-cli-extensions.stack-hci-vm
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for stack_hci_vm-1.14.5-py3-none-any.whl
  - kubernetes not installed
  - websocket-client not installed
  - pyyaml not installed</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- azure-cli-extensions.stack-hci-vm

  :white_check_mark: 27 packages built:

- aks-mcp-server
- azure-cli
- azure-cli-extensions.acrtransfer
- azure-cli-extensions.aks-preview
- azure-cli-extensions.azure-changesafety
- azure-cli-extensions.azure-firewall
- azure-cli-extensions.cdn
- azure-cli-extensions.databricks
- azure-cli-extensions.dataprotection
- azure-cli-extensions.fileshares
- azure-cli-extensions.fleet
- azure-cli-extensions.front-door
- azure-cli-extensions.horizondb
- azure-cli-extensions.maintenance
- azure-cli-extensions.managednetworkfabric
- azure-cli-extensions.monitor-pipeline-group
- azure-cli-extensions.planetarycomputer
- azure-cli-extensions.quantum
- azure-cli-extensions.relationship
- azure-cli-extensions.servicegroup
- azure-cli-extensions.sftp
- azure-cli-extensions.stream-analytics
- python313Packages.azure-mgmt-cognitiveservices
- python313Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-cognitiveservices
- python314Packages.azure-mgmt-containerservice
- vscode-extensions.ms-azuretools.vscode-bicep

---

azure-cli-extensions.stack-hci-vm
<pre>Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for stack_hci_vm-1.14.5-py3-none-any.whl
  - kubernetes not installed
  - websocket-client not installed
  - pyyaml not installed</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- azure-cli-extensions.stack-hci-vm

  :white_check_mark: 28 packages built:

- aks-mcp-server
- azure-cli
- azure-cli-extensions.acrtransfer
- azure-cli-extensions.aks-preview
- azure-cli-extensions.azure-changesafety
- azure-cli-extensions.azure-firewall
- azure-cli-extensions.cdn
- azure-cli-extensions.databricks
- azure-cli-extensions.dataprotection
- azure-cli-extensions.fileshares
- azure-cli-extensions.fleet
- azure-cli-extensions.front-door
- azure-cli-extensions.horizondb
- azure-cli-extensions.maintenance
- azure-cli-extensions.managednetworkfabric
- azure-cli-extensions.monitor-pipeline-group
- azure-cli-extensions.planetarycomputer
- azure-cli-extensions.quantum
- azure-cli-extensions.relationship
- azure-cli-extensions.servicegroup
- azure-cli-extensions.sftp
- azure-cli-extensions.stream-analytics
- prowler
- python313Packages.azure-mgmt-cognitiveservices
- python313Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-cognitiveservices
- python314Packages.azure-mgmt-containerservice
- vscode-extensions.ms-azuretools.vscode-bicep

---

azure-cli-extensions.stack-hci-vm
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for stack_hci_vm-1.14.5-py3-none-any.whl
  - kubernetes not installed
  - websocket-client not installed
  - pyyaml not installed</pre>
