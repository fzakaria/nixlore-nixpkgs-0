From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinytuya: 1.17.4 -> 1.17.6
Date: Sat, 28 Mar 2026 15:15:37 +0000
Message-ID: <493599.c4148244300@nixpkgs.nixlore.dev>
In-Reply-To: <493599@nixpkgs.nixlore.dev>
References: <493599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493599#issuecomment-4148244300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493599`
Commit: `d12c71471eca787504a5ec94cf2cbb43557d49dd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.tuya_local

  :white_check_mark: 4 packages built:

- python313Packages.tinytuya
- python313Packages.tinytuya.dist
- python314Packages.tinytuya
- python314Packages.tinytuya.dist

---

Error logs: `x86_64-linux`

home-assistant-custom-components.tuya_local
<pre>no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/daakrjv4jp10lbmb9psjc2i65958pb45-python3.14-make-all-tuya_local-2026.2.0
checking for references to /build/ in /nix/store/daakrjv4jp10lbmb9psjc2i65958pb45-python3.14-make-all-tuya_local-2026.2.0...
patching script interpreter paths in /nix/store/daakrjv4jp10lbmb9psjc2i65958pb45-python3.14-make-all-tuya_local-2026.2.0
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
Executing manifestCheckPhase
Checking manifests ./custom_components/tuya_local/manifest.json
  - tinytuya==1.17.4 not satisfied by version 1.17.6</pre>
