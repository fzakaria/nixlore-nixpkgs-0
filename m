From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.unsloth 2025.8.1 -> 2025.8.9 and dependency update
Date: Wed, 27 Aug 2025 19:24:57 +0000
Message-ID: <437079.c3229480798@nixpkgs.nixlore.dev>
In-Reply-To: <437079@nixpkgs.nixlore.dev>
References: <437079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437079#issuecomment-3229480798
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437079`
Commit: `e79e4ad908da96a89ed0f47c5b41e565ef076128`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.unsloth
- python312Packages.unsloth.dist

  :white_check_mark: 10 packages built:

- python312Packages.cut-cross-entropy
- python312Packages.cut-cross-entropy.dist
- python312Packages.trl
- python312Packages.trl.dist
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python313Packages.cut-cross-entropy
- python313Packages.cut-cross-entropy.dist
- python313Packages.trl
- python313Packages.trl.dist

---

Error logs: `x86_64-linux`

python312Packages.unsloth
<pre>adding 'unsloth/utils/__init__.py'
adding 'unsloth/utils/hf_hub.py'
adding 'unsloth-2025.8.9.dist-info/licenses/LICENSE'
adding 'unsloth-2025.8.9.dist-info/METADATA'
adding 'unsloth-2025.8.9.dist-info/WHEEL'
adding 'unsloth-2025.8.9.dist-info/top_level.txt'
adding 'unsloth-2025.8.9.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built unsloth-2025.8.9-py3-none-any.whl
Finished creating a wheel...
/build/unsloth-2025.8.9/dist /build/unsloth-2025.8.9
Unpacking to: unpacked/unsloth-2025.8.9...OK
Repacking wheel as ./unsloth-2025.8.9-py3-none-any.whl...OK
/build/unsloth-2025.8.9
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unsloth-2025.8.9-py3-none-any.whl
  - datasets<4.0.0,>=3.4.1 not satisfied by version 4.0.0</pre>
