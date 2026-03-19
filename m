From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgl: 0.60.9 -> 0.60.10
Date: Thu, 19 Mar 2026 07:52:40 +0000
Message-ID: <499288.c4088423244@nixpkgs.nixlore.dev>
In-Reply-To: <499288@nixpkgs.nixlore.dev>
References: <499288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499288#issuecomment-4088423244
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499288`
Commit: `4b22f7d34513de66c21e7f33f312c73249fc991e`

---
### `x86_64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- haskellPackages.casadi-bindings
- haskellPackages.casadi-bindings-control
- haskellPackages.casadi-bindings-control.doc
- haskellPackages.casadi-bindings-core
- haskellPackages.casadi-bindings-core.doc
- haskellPackages.casadi-bindings-ipopt-interface
- haskellPackages.casadi-bindings-ipopt-interface.doc
- haskellPackages.casadi-bindings-snopt-interface
- haskellPackages.casadi-bindings-snopt-interface.doc
- haskellPackages.casadi-bindings.doc
- haskellPackages.dynobud
- haskellPackages.dynobud.doc
- python314Packages.ortools
- python314Packages.ortools.python

  :x: 12 packages failed to build:

- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.mim-solvers
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python314Packages.aerosandbox
- python314Packages.aerosandbox.dist
- python314Packages.mim-solvers
- python314Packages.neuralfoil
- python314Packages.neuralfoil.dist
- skypilot
- skypilot.dist

  :white_check_mark: 65 packages built:

- aligator
- aligator.doc
- bonmin
- casadi
- cbc
- cgl
- crocoddyl
- crocoddyl.doc
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- librelane
- librelane.dist
- mim-solvers
- minizinc
- minizinc-ide
- ndcurves
- ndcurves.doc
- nixpkgs-manual
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- pinocchio
- pinocchio.doc
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pulp
- python313Packages.pulp.dist
- python313Packages.pyschedule
- python313Packages.pyschedule.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
- python313Packages.tsid
- python313Packages.tsid.doc
- python314Packages.aligator
- python314Packages.aligator.doc
- python314Packages.casadi
- python314Packages.crocoddyl
- python314Packages.crocoddyl.doc
- python314Packages.example-robot-data
- python314Packages.example-robot-data.doc
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.pulp
- python314Packages.pulp.dist
- python314Packages.pyschedule
- python314Packages.pyschedule.dist
- python314Packages.tsid
- python314Packages.tsid.doc
- tsid
- tsid.doc

---

Error logs: `x86_64-linux`

python313Packages.aerosandbox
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
Checking runtime dependencies for AeroSandbox-4.2.8-py3-none-any.whl
  - casadi not installed
  - neuralfoil not installed</pre>

python313Packages.mim-solvers
<pre>    converged = ddp0.solve(xs_init, us_init, 0)
  File &quot;/build/source/tests/python/test_qp_solo_all.py&quot;, line 44, in calc
    data.r[0] = np.array([self.mu * F[2] - np.sqrt(F[0] ** 2 + F[1] ** 2)])
    ~~~~~~^^^
ValueError: setting an array element with a sequence.

3/8 Test  #9: py-test-qp-ur5-all ...............   Passed    7.98 sec
4/8 Test  #7: py-test-sqp-ur5-convergence ......   Passed    9.57 sec
5/8 Test  #3: py-test-clqr-stagewise-admm ......   Passed   35.64 sec
6/8 Test  #8: py-test-csqp-ur5 .................   Passed  102.62 sec
7/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed  162.23 sec
8/8 Test  #1: py-test-clqr-convergence-all .....   Passed  163.18 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) = 163.18 sec

The following tests FAILED:
	 10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>

python314Packages.mim-solvers
<pre>    converged = ddp0.solve(xs_init, us_init, 0)
  File &quot;/build/source/tests/python/test_qp_solo_all.py&quot;, line 44, in calc
    data.r[0] = np.array([self.mu * F[2] - np.sqrt(F[0] ** 2 + F[1] ** 2)])
    ~~~~~~^^^
ValueError: setting an array element with a sequence.

3/8 Test  #9: py-test-qp-ur5-all ...............   Passed    5.90 sec
4/8 Test  #7: py-test-sqp-ur5-convergence ......   Passed    7.88 sec
5/8 Test  #3: py-test-clqr-stagewise-admm ......   Passed   32.93 sec
6/8 Test  #8: py-test-csqp-ur5 .................   Passed   98.32 sec
7/8 Test  #1: py-test-clqr-convergence-all .....   Passed  165.44 sec
8/8 Test  #6: py-test-sqp-taichi-convergence ...   Passed  166.98 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) = 167.00 sec

The following tests FAILED:
	 10 - py-test-qp-solo-all (Failed)
Errors while running CTest</pre>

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
removing build/bdist.linux-x86_64/wheel
Successfully built skypilot-0.8.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for skypilot-0.8.1-py3-none-any.whl
  - wheel&lt;0.46.0 not satisfied by version 0.46.1</pre>
