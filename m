From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lm-eval: 0.4.9.1 -> 0.4.9.2; python3Packages.mlx: 0.30.1 -> 0.30.3; python3Packages.mlx-lm: 0.30.2 -> 0.30.4
Date: Fri, 23 Jan 2026 01:12:32 +0000
Message-ID: <482847.c3787650470@nixpkgs.nixlore.dev>
In-Reply-To: <482847@nixpkgs.nixlore.dev>
References: <482847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482847#issuecomment-3787650470
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482847`
Commit: `fccfbc43c67da090cabbf92d9de776e58be32ed4`

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- exo
- exo.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.mlx
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mlx.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.mlx
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.mlx.dist
- ramalama
- ramalama.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- exo
- exo.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.mlx
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mlx.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.mlx
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.mlx.dist
- ramalama
- ramalama.dist

---
### `aarch64-darwin`

  :x: 16 packages failed to build:

- exo
- exo.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mlx-vlm
- python313Packages.mlx-vlm.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.mlx-vlm
- python314Packages.mlx-vlm.dist
- python314Packages.xgrammar
- python314Packages.xgrammar.dist
- ramalama
- ramalama.dist

  :white_check_mark: 8 packages built:

- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.mlx
- python313Packages.mlx.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.mlx
- python314Packages.mlx.dist

---

Error logs: `aarch64-darwin`

python313Packages.mlx-lm
<pre>adding &#x27;mlx_lm/tuner/trainer.py&#x27;
adding &#x27;mlx_lm/tuner/utils.py&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/METADATA&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/WHEEL&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/entry_points.txt&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/top_level.txt&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built mlx_lm-0.30.4-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-10521-482270788/source/dist /nix/var/nix/builds/nix-10521-482270788/source
Unpacking to: unpacked/mlx_lm-0.30.4...OK
Repacking wheel as ./mlx_lm-0.30.4-py3-none-any.whl...OK
/nix/var/nix/builds/nix-10521-482270788/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlx_lm-0.30.4-py3-none-any.whl
  - mlx&gt;=0.30.3 not satisfied by version 0.30.3.dev20260123</pre>

python314Packages.mlx-lm
<pre>adding &#x27;mlx_lm/tuner/trainer.py&#x27;
adding &#x27;mlx_lm/tuner/utils.py&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/METADATA&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/WHEEL&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/entry_points.txt&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/top_level.txt&#x27;
adding &#x27;mlx_lm-0.30.4.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built mlx_lm-0.30.4-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-35943-3545337115/source/dist /nix/var/nix/builds/nix-35943-3545337115/source
Unpacking to: unpacked/mlx_lm-0.30.4...OK
Repacking wheel as ./mlx_lm-0.30.4-py3-none-any.whl...OK
/nix/var/nix/builds/nix-35943-3545337115/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlx_lm-0.30.4-py3-none-any.whl
  - mlx&gt;=0.30.3 not satisfied by version 0.30.3.dev20260122</pre>
