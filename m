From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] azure-cli: 2.84.0 -> 2.85.0
Date: Mon, 13 Apr 2026 18:15:07 +0000
Message-ID: <509627.c4238623204@nixpkgs.nixlore.dev>
In-Reply-To: <509627@nixpkgs.nixlore.dev>
References: <509627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509627#issuecomment-4238623204
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509627`
Commit: [`ac793e14dcd0bf10ef2327959e5309abe974df2f`](https://github.com/NixOS/nixpkgs/commit/ac793e14dcd0bf10ef2327959e5309abe974df2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac793e14dcd0bf10ef2327959e5309abe974df2f..pull/509627/head))
Merge: [`589e634eeff047df77c10e04b48503bfcad88af8`](https://github.com/NixOS/nixpkgs/commit/589e634eeff047df77c10e04b48503bfcad88af8)

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/24356829989

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- azure-cli-extensions.stack-hci-vm
- azure-cli-extensions.stack-hci-vm.dist

  :white_check_mark: 60 packages built:

- aks-mcp-server
- azure-cli
- azure-cli-extensions.acrtransfer
- azure-cli-extensions.acrtransfer.dist
- azure-cli-extensions.aks-preview
- azure-cli-extensions.aks-preview.dist
- azure-cli-extensions.amlfs
- azure-cli-extensions.amlfs.dist
- azure-cli-extensions.appnet-preview
- azure-cli-extensions.appnet-preview.dist
- azure-cli-extensions.azure-firewall
- azure-cli-extensions.azure-firewall.dist
- azure-cli-extensions.computelimit
- azure-cli-extensions.computelimit.dist
- azure-cli-extensions.confluent
- azure-cli-extensions.confluent.dist
- azure-cli-extensions.dataprotection
- azure-cli-extensions.dataprotection.dist
- azure-cli-extensions.durabletask
- azure-cli-extensions.durabletask.dist
- azure-cli-extensions.edge-action
- azure-cli-extensions.edge-action.dist
- azure-cli-extensions.managednetworkfabric
- azure-cli-extensions.managednetworkfabric.dist
- azure-cli-extensions.migrate
- azure-cli-extensions.migrate.dist
- azure-cli-extensions.networkcloud
- azure-cli-extensions.networkcloud.dist
- azure-cli-extensions.new-relic
- azure-cli-extensions.new-relic.dist
- azure-cli-extensions.nginx
- azure-cli-extensions.nginx.dist
- azure-cli-extensions.oracle-database
- azure-cli-extensions.oracle-database.dist
- azure-cli-extensions.standbypool
- azure-cli-extensions.standbypool.dist
- azure-cli-extensions.stream-analytics
- azure-cli-extensions.stream-analytics.dist
- azure-cli-extensions.workload-orchestration
- azure-cli-extensions.workload-orchestration.dist
- azure-cli.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-appconfiguration
- python313Packages.azure-mgmt-appconfiguration.dist
- python313Packages.azure-mgmt-containerregistry
- python313Packages.azure-mgmt-containerregistry.dist
- python313Packages.azure-mgmt-containerregistrytasks
- python313Packages.azure-mgmt-containerregistrytasks.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist
- python314Packages.azure-mgmt-appconfiguration
- python314Packages.azure-mgmt-appconfiguration.dist
- python314Packages.azure-mgmt-containerregistry
- python314Packages.azure-mgmt-containerregistry.dist
- python314Packages.azure-mgmt-containerregistrytasks
- python314Packages.azure-mgmt-containerregistrytasks.dist
- python314Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-linux`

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
Checking runtime dependencies for stack_hci_vm-1.13.0-py3-none-any.whl
  - kubernetes not installed
  - websocket-client not installed
  - pyyaml not installed</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- azure-cli-extensions.stack-hci-vm
- azure-cli-extensions.stack-hci-vm.dist

  :white_check_mark: 59 packages built:

- aks-mcp-server
- azure-cli
- azure-cli-extensions.acrtransfer
- azure-cli-extensions.acrtransfer.dist
- azure-cli-extensions.aks-preview
- azure-cli-extensions.aks-preview.dist
- azure-cli-extensions.amlfs
- azure-cli-extensions.amlfs.dist
- azure-cli-extensions.appnet-preview
- azure-cli-extensions.appnet-preview.dist
- azure-cli-extensions.azure-firewall
- azure-cli-extensions.azure-firewall.dist
- azure-cli-extensions.computelimit
- azure-cli-extensions.computelimit.dist
- azure-cli-extensions.confluent
- azure-cli-extensions.confluent.dist
- azure-cli-extensions.dataprotection
- azure-cli-extensions.dataprotection.dist
- azure-cli-extensions.durabletask
- azure-cli-extensions.durabletask.dist
- azure-cli-extensions.edge-action
- azure-cli-extensions.edge-action.dist
- azure-cli-extensions.managednetworkfabric
- azure-cli-extensions.managednetworkfabric.dist
- azure-cli-extensions.migrate
- azure-cli-extensions.migrate.dist
- azure-cli-extensions.networkcloud
- azure-cli-extensions.networkcloud.dist
- azure-cli-extensions.new-relic
- azure-cli-extensions.new-relic.dist
- azure-cli-extensions.nginx
- azure-cli-extensions.nginx.dist
- azure-cli-extensions.oracle-database
- azure-cli-extensions.oracle-database.dist
- azure-cli-extensions.standbypool
- azure-cli-extensions.standbypool.dist
- azure-cli-extensions.stream-analytics
- azure-cli-extensions.stream-analytics.dist
- azure-cli-extensions.workload-orchestration
- azure-cli-extensions.workload-orchestration.dist
- azure-cli.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-appconfiguration
- python313Packages.azure-mgmt-appconfiguration.dist
- python313Packages.azure-mgmt-containerregistry
- python313Packages.azure-mgmt-containerregistry.dist
- python313Packages.azure-mgmt-containerregistrytasks
- python313Packages.azure-mgmt-containerregistrytasks.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist
- python314Packages.azure-mgmt-appconfiguration
- python314Packages.azure-mgmt-appconfiguration.dist
- python314Packages.azure-mgmt-containerregistry
- python314Packages.azure-mgmt-containerregistry.dist
- python314Packages.azure-mgmt-containerregistrytasks
- python314Packages.azure-mgmt-containerregistrytasks.dist
- python314Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice.dist

---

Error logs: `aarch64-linux`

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
Checking runtime dependencies for stack_hci_vm-1.13.0-py3-none-any.whl
  - kubernetes not installed
  - websocket-client not installed
  - pyyaml not installed</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- azure-cli-extensions.stack-hci-vm
- azure-cli-extensions.stack-hci-vm.dist

  :white_check_mark: 58 packages built:

- aks-mcp-server
- azure-cli
- azure-cli-extensions.acrtransfer
- azure-cli-extensions.acrtransfer.dist
- azure-cli-extensions.aks-preview
- azure-cli-extensions.aks-preview.dist
- azure-cli-extensions.amlfs
- azure-cli-extensions.amlfs.dist
- azure-cli-extensions.appnet-preview
- azure-cli-extensions.appnet-preview.dist
- azure-cli-extensions.azure-firewall
- azure-cli-extensions.azure-firewall.dist
- azure-cli-extensions.computelimit
- azure-cli-extensions.computelimit.dist
- azure-cli-extensions.confluent
- azure-cli-extensions.confluent.dist
- azure-cli-extensions.dataprotection
- azure-cli-extensions.dataprotection.dist
- azure-cli-extensions.durabletask
- azure-cli-extensions.durabletask.dist
- azure-cli-extensions.edge-action
- azure-cli-extensions.edge-action.dist
- azure-cli-extensions.managednetworkfabric
- azure-cli-extensions.managednetworkfabric.dist
- azure-cli-extensions.migrate
- azure-cli-extensions.migrate.dist
- azure-cli-extensions.networkcloud
- azure-cli-extensions.networkcloud.dist
- azure-cli-extensions.new-relic
- azure-cli-extensions.new-relic.dist
- azure-cli-extensions.nginx
- azure-cli-extensions.nginx.dist
- azure-cli-extensions.oracle-database
- azure-cli-extensions.oracle-database.dist
- azure-cli-extensions.standbypool
- azure-cli-extensions.standbypool.dist
- azure-cli-extensions.stream-analytics
- azure-cli-extensions.stream-analytics.dist
- azure-cli-extensions.workload-orchestration
- azure-cli-extensions.workload-orchestration.dist
- azure-cli.dist
- python313Packages.azure-mgmt-appconfiguration
- python313Packages.azure-mgmt-appconfiguration.dist
- python313Packages.azure-mgmt-containerregistry
- python313Packages.azure-mgmt-containerregistry.dist
- python313Packages.azure-mgmt-containerregistrytasks
- python313Packages.azure-mgmt-containerregistrytasks.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist
- python314Packages.azure-mgmt-appconfiguration
- python314Packages.azure-mgmt-appconfiguration.dist
- python314Packages.azure-mgmt-containerregistry
- python314Packages.azure-mgmt-containerregistry.dist
- python314Packages.azure-mgmt-containerregistrytasks
- python314Packages.azure-mgmt-containerregistrytasks.dist
- python314Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-darwin`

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
Checking runtime dependencies for stack_hci_vm-1.13.0-py3-none-any.whl
  - kubernetes not installed
  - websocket-client not installed
  - pyyaml not installed</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- azure-cli-extensions.stack-hci-vm
- azure-cli-extensions.stack-hci-vm.dist
- prowler
- prowler.dist

  :white_check_mark: 58 packages built:

- aks-mcp-server
- azure-cli
- azure-cli-extensions.acrtransfer
- azure-cli-extensions.acrtransfer.dist
- azure-cli-extensions.aks-preview
- azure-cli-extensions.aks-preview.dist
- azure-cli-extensions.amlfs
- azure-cli-extensions.amlfs.dist
- azure-cli-extensions.appnet-preview
- azure-cli-extensions.appnet-preview.dist
- azure-cli-extensions.azure-firewall
- azure-cli-extensions.azure-firewall.dist
- azure-cli-extensions.computelimit
- azure-cli-extensions.computelimit.dist
- azure-cli-extensions.confluent
- azure-cli-extensions.confluent.dist
- azure-cli-extensions.dataprotection
- azure-cli-extensions.dataprotection.dist
- azure-cli-extensions.durabletask
- azure-cli-extensions.durabletask.dist
- azure-cli-extensions.edge-action
- azure-cli-extensions.edge-action.dist
- azure-cli-extensions.managednetworkfabric
- azure-cli-extensions.managednetworkfabric.dist
- azure-cli-extensions.migrate
- azure-cli-extensions.migrate.dist
- azure-cli-extensions.networkcloud
- azure-cli-extensions.networkcloud.dist
- azure-cli-extensions.new-relic
- azure-cli-extensions.new-relic.dist
- azure-cli-extensions.nginx
- azure-cli-extensions.nginx.dist
- azure-cli-extensions.oracle-database
- azure-cli-extensions.oracle-database.dist
- azure-cli-extensions.standbypool
- azure-cli-extensions.standbypool.dist
- azure-cli-extensions.stream-analytics
- azure-cli-extensions.stream-analytics.dist
- azure-cli-extensions.workload-orchestration
- azure-cli-extensions.workload-orchestration.dist
- azure-cli.dist
- python313Packages.azure-mgmt-appconfiguration
- python313Packages.azure-mgmt-appconfiguration.dist
- python313Packages.azure-mgmt-containerregistry
- python313Packages.azure-mgmt-containerregistry.dist
- python313Packages.azure-mgmt-containerregistrytasks
- python313Packages.azure-mgmt-containerregistrytasks.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist
- python314Packages.azure-mgmt-appconfiguration
- python314Packages.azure-mgmt-appconfiguration.dist
- python314Packages.azure-mgmt-containerregistry
- python314Packages.azure-mgmt-containerregistry.dist
- python314Packages.azure-mgmt-containerregistrytasks
- python314Packages.azure-mgmt-containerregistrytasks.dist
- python314Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `aarch64-darwin`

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
Checking runtime dependencies for stack_hci_vm-1.13.0-py3-none-any.whl
  - kubernetes not installed
  - websocket-client not installed
  - pyyaml not installed</pre>
