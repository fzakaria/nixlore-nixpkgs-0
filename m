From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbc: 2.10.4 -> 2.10.12
Date: Sun, 05 Oct 2025 22:10:03 +0000
Message-ID: <435904.c3369371256@nixpkgs.nixlore.dev>
In-Reply-To: <435904@nixpkgs.nixlore.dev>
References: <435904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435904#issuecomment-3369371256
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435904`
Commit: `f6620e26a4e1a1e8774b8a367a8d848518d9e216`

---
### `aarch64-darwin`

  :x: 50 packages failed to build:

- aligator
- aligator.doc
- crocoddyl
- crocoddyl.doc
- mim-solvers
- ndcurves
- ndcurves.doc
- openroad
- pinocchio
- pinocchio.doc
- proxsuite-nlp
- proxsuite-nlp.doc
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.mim-solvers
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.proxsuite-nlp
- python312Packages.proxsuite-nlp.doc
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.tsid
- python312Packages.tsid.doc
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.proxsuite-nlp
- python313Packages.proxsuite-nlp.doc
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- skypilot
- skypilot.dist
- tsid
- tsid.doc

  :white_check_mark: 36 packages built:

- bonmin
- casadi
- cbc
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- minizinc
- minizincide
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.casadi
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.ortools (python312Packages.ortools.python)
- python312Packages.pulp
- python312Packages.pulp.dist
- python312Packages.pyschedule
- python312Packages.pyschedule.dist
- python312Packages.snakemake
- python312Packages.snakemake-storage-plugin-s3
- python312Packages.snakemake-storage-plugin-s3.dist
- python312Packages.snakemake.dist
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.casadi
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.pulp
- python313Packages.pulp.dist
- python313Packages.pyschedule
- python313Packages.pyschedule.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- snakemake.dist (python313Packages.snakemake.dist)

---

Error logs: `aarch64-darwin`

skypilot
<pre>adding &#x27;sky/utils/kubernetes/gpu_labeler.py&#x27;
adding &#x27;sky/utils/kubernetes/k8s_gpu_labeler_job.yaml&#x27;
adding &#x27;sky/utils/kubernetes/k8s_gpu_labeler_setup.yaml&#x27;
adding &#x27;sky/utils/kubernetes/rsync_helper.sh&#x27;
adding &#x27;sky/utils/kubernetes/ssh_jump_lifecycle_manager.py&#x27;
adding &#x27;skypilot-0.8.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;skypilot-0.8.1.dist-info/METADATA&#x27;
adding &#x27;skypilot-0.8.1.dist-info/WHEEL&#x27;
adding &#x27;skypilot-0.8.1.dist-info/entry_points.txt&#x27;
adding &#x27;skypilot-0.8.1.dist-info/top_level.txt&#x27;
adding &#x27;skypilot-0.8.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built skypilot-0.8.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for skypilot-0.8.1-py3-none-any.whl
  - wheel&lt;0.46.0 not satisfied by version 0.46.1</pre>
