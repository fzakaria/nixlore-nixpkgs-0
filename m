From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymitsubishi: 0.5.0 -> 0.5.1
Date: Mon, 13 Apr 2026 11:54:17 +0000
Message-ID: <508252.c4236165644@nixpkgs.nixlore.dev>
In-Reply-To: <508252@nixpkgs.nixlore.dev>
References: <508252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508252#issuecomment-4236165644
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508252`
Commit: [`4888cf8a16edef7a42751dc49c199db61327b3e4`](https://github.com/NixOS/nixpkgs/commit/4888cf8a16edef7a42751dc49c199db61327b3e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4888cf8a16edef7a42751dc49c199db61327b3e4..pull/508252/head))
Merge: [`0db436928bde36db3b02c539c946e9aee8104e4b`](https://github.com/NixOS/nixpkgs/commit/0db436928bde36db3b02c539c946e9aee8104e4b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24341759029

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.mitsubishi

  :white_check_mark: 4 packages built:

- python313Packages.pymitsubishi
- python313Packages.pymitsubishi.dist
- python314Packages.pymitsubishi
- python314Packages.pymitsubishi.dist

---

Error logs: `x86_64-linux`

home-assistant-custom-components.mitsubishi
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/vw69xhq64i8vgpvgkarcgxbvr5i960dw-python3.14-pymitsubishi-mitsubishi-0.5.5
checking for references to /build/ in /nix/store/vw69xhq64i8vgpvgkarcgxbvr5i960dw-python3.14-pymitsubishi-mitsubishi-0.5.5...
patching script interpreter paths in /nix/store/vw69xhq64i8vgpvgkarcgxbvr5i960dw-python3.14-pymitsubishi-mitsubishi-0.5.5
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
Checking manifests ./custom_components/mitsubishi/manifest.json
  - pymitsubishi==0.5.0 not satisfied by version 0.5.1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.mitsubishi

  :white_check_mark: 4 packages built:

- python313Packages.pymitsubishi
- python313Packages.pymitsubishi.dist
- python314Packages.pymitsubishi
- python314Packages.pymitsubishi.dist

---

Error logs: `aarch64-linux`

home-assistant-custom-components.mitsubishi
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/542mqa509pmn80377m1laqjmq5fxr2qp-python3.14-pymitsubishi-mitsubishi-0.5.5
checking for references to /build/ in /nix/store/542mqa509pmn80377m1laqjmq5fxr2qp-python3.14-pymitsubishi-mitsubishi-0.5.5...
patching script interpreter paths in /nix/store/542mqa509pmn80377m1laqjmq5fxr2qp-python3.14-pymitsubishi-mitsubishi-0.5.5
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
Checking manifests ./custom_components/mitsubishi/manifest.json
  - pymitsubishi==0.5.0 not satisfied by version 0.5.1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pymitsubishi
- python313Packages.pymitsubishi.dist
- python314Packages.pymitsubishi
- python314Packages.pymitsubishi.dist
