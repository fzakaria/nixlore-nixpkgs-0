From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.aiohomematic: 2025.8.10 -> 2025.9.1
Date: Tue, 09 Sep 2025 20:06:11 +0000
Message-ID: <441556.c3272106376@nixpkgs.nixlore.dev>
In-Reply-To: <441556@nixpkgs.nixlore.dev>
References: <441556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441556#issuecomment-3272106376
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441556`
Commit: `15917e410d1c9d5d63d7967886bc779cb1cb15e4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.homematicip_local

  :white_check_mark: 2 packages built:

- python313Packages.aiohomematic
- python313Packages.aiohomematic.dist

---

Error logs: `x86_64-linux`

home-assistant-custom-components.homematicip_local
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/m9f02f15i3k4qqprw225ba3g8yrzj14s-python3.13-SukramJ-homematicip_local-1.86.0
checking for references to /build/ in /nix/store/m9f02f15i3k4qqprw225ba3g8yrzj14s-python3.13-SukramJ-homematicip_local-1.86.0...
patching script interpreter paths in /nix/store/m9f02f15i3k4qqprw225ba3g8yrzj14s-python3.13-SukramJ-homematicip_local-1.86.0
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;manifestCheckPhase&quot; }
Executing manifestCheckPhase
Checking manifests ./custom_components/homematicip_local/manifest.json
  - aiohomematic==2025.8.10 not satisfied by version 2025.9.1</pre>
