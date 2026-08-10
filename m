From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cupy: 14.0.1 -> 14.1.1
Date: Mon, 10 Aug 2026 21:45:32 +0000
Message-ID: <551032.c5246396937@nixpkgs.nixlore.dev>
In-Reply-To: <551032@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032#issuecomment-5246396937
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551032 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `2114e9c0e159814ebccbb930d5734474afed99f9`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tebreak

  :x: 26 packages failed to build:

- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.deepspeed
- python313Packages.gymnasium
- python313Packages.kserve
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.pettingzoo
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tianshou
- python313Packages.torchrl
- python313Packages.vllm
- python313Packages.vmas
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.deepspeed
- python314Packages.kserve
- python314Packages.scanpy
- python314Packages.scikit-bio
- python314Packages.vllm
- vllm

  :white_check_mark: 11 packages built:

- alpaca
- backgroundremover
- python313Packages.cupy
- python313Packages.emerge
- python313Packages.pymatting
- python313Packages.rembg
- python314Packages.cupy
- python314Packages.emerge
- python314Packages.pymatting
- python314Packages.rembg
- rembg

---

Error logs: `x86_64-linux`

python313Packages.array-api-compat
<pre>/nix/store/w2789vcb6ny1zrkcyl08jb0zg1hv2y7z-python3.13-cupy-14.1.1/lib/python3.13/site-packages/cupy/cuda/__init__.py:13: in &lt;module&gt;
    from cupy.cuda import compiler  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/w2789vcb6ny1zrkcyl08jb0zg1hv2y7z-python3.13-cupy-14.1.1/lib/python3.13/site-packages/cupy/cuda/compiler.py:61: in &lt;module&gt;
    _kernel_cache_backend: _KernelCacheBackend = _DiskKernelCacheBackend()
                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/w2789vcb6ny1zrkcyl08jb0zg1hv2y7z-python3.13-cupy-14.1.1/lib/python3.13/site-packages/cupy/cuda/_compiler_cache.py:89: in __init__
    os.makedirs(self._cache_dir, exist_ok=True)
&lt;frozen os&gt;:218: in makedirs
    ???
&lt;frozen os&gt;:218: in makedirs
    ???
&lt;frozen os&gt;:228: in makedirs
    ???
E   PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
=========================== short test summary info ============================
ERROR tests/test_cupy.py - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR tests/test_dask.py - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
====================== 108 deselected, 2 errors in 5.04s =======================</pre>

python313Packages.deepspeed
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: deepspeed
[2026-08-10 21:28:35,338] [WARNING] [real_accelerator.py:199:get_accelerator] Setting accelerator to CPU. If you have GPU or other accelerator, we were unable to detect it.
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;deepspeed&#x27; derivation has version &#x27;0.19.2&#x27; but .dist-info/METADATA specifies version &#x27;0.19.2+unknown&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.array-api-compat
<pre>/nix/store/80x43dd7isn55vvm3ppyql1g4bd83n4s-python3.14-cupy-14.1.1/lib/python3.14/site-packages/cupy/cuda/__init__.py:13: in &lt;module&gt;
    from cupy.cuda import compiler  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/80x43dd7isn55vvm3ppyql1g4bd83n4s-python3.14-cupy-14.1.1/lib/python3.14/site-packages/cupy/cuda/compiler.py:61: in &lt;module&gt;
    _kernel_cache_backend: _KernelCacheBackend = _DiskKernelCacheBackend()
                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/80x43dd7isn55vvm3ppyql1g4bd83n4s-python3.14-cupy-14.1.1/lib/python3.14/site-packages/cupy/cuda/_compiler_cache.py:89: in __init__
    os.makedirs(self._cache_dir, exist_ok=True)
&lt;frozen os&gt;:226: in makedirs
    ???
&lt;frozen os&gt;:226: in makedirs
    ???
&lt;frozen os&gt;:236: in makedirs
    ???
E   PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
=========================== short test summary info ============================
ERROR tests/test_cupy.py - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR tests/test_dask.py - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
====================== 108 deselected, 2 errors in 5.59s =======================</pre>

python314Packages.deepspeed
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: deepspeed
[2026-08-10 21:27:45,761] [WARNING] [real_accelerator.py:199:get_accelerator] Setting accelerator to CPU. If you have GPU or other accelerator, we were unable to detect it.
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;deepspeed&#x27; derivation has version &#x27;0.19.2&#x27; but .dist-info/METADATA specifies version &#x27;0.19.2+unknown&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
