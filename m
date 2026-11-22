From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-compute: 37.2.0 -> 39.0.0
Date: Sun, 22 Nov 2026 11:01:39 +0000
Message-ID: <591685.c7078170698@nixpkgs.nixlore.dev>
In-Reply-To: <591685@nixpkgs.nixlore.dev>
References: <591685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591685#issuecomment-7078170698
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591685`
Commit: `b8068a8c93a47fa1e3047e9717b561613445ebd2`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- azure-cli-extensions.cloud-service

  ✅ 6 packages built:

- python314Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute
- azurefox
- prowler
- barman
- scoutsuite

---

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
  - azure-mgmt-compute~=33.0.0 not satisfied by version 39.0.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 39.0.0</pre>
