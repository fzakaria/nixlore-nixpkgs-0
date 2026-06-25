From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.midea-local: 6.8.0 -> 6.9.0
Date: Thu, 25 Jun 2026 12:11:10 +0000
Message-ID: <535245.c4799058613@nixpkgs.nixlore.dev>
In-Reply-To: <535245@nixpkgs.nixlore.dev>
References: <535245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535245#issuecomment-4799058613
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535245`
Commit: `839992b7f1bb10bf94c2b405cdaa229abdbb5380`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.midea_ac_lan

  :white_check_mark: 2 packages built:

- python313Packages.midea-local
- python314Packages.midea-local

---

home-assistant-custom-components.midea_ac_lan
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/4qcywhmban7syr8rnhay4g4zqh1dp4aj-python3.14-wuwentao-midea_ac_lan-0.6.12
checking for references to /build/ in /nix/store/4qcywhmban7syr8rnhay4g4zqh1dp4aj-python3.14-wuwentao-midea_ac_lan-0.6.12...
patching script interpreter paths in /nix/store/4qcywhmban7syr8rnhay4g4zqh1dp4aj-python3.14-wuwentao-midea_ac_lan-0.6.12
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
Checking manifests ./custom_components/midea_ac_lan/manifest.json
  - midea-local==6.8.0 not satisfied by version 6.9.0</pre>
