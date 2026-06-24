From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-common: migrate to pyproject
Date: Wed, 24 Jun 2026 14:20:48 +0000
Message-ID: <528248.c4790252450@nixpkgs.nixlore.dev>
In-Reply-To: <528248@nixpkgs.nixlore.dev>
References: <528248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528248#issuecomment-4790252450
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528248`
Commit: `170a5615332e72bb22d7eaefaff8f501970cee33`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist

  :white_check_mark: 28 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- barman
- barman.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-common
- python313Packages.azure-mgmt-common.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-common
- python314Packages.azure-mgmt-common.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
- python314Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource.dist
- python314Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-linux`

azure-cli-extensions.cloud-service
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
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
Checking runtime dependencies for cloud_service-1.0.1-py3-none-any.whl
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0</pre>
