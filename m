From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cuda-pathfinder: 1.8.4 -> 1.8.5
Date: Sun, 01 Nov 2026 21:39:48 +0000
Message-ID: <581817.c6564267559@nixpkgs.nixlore.dev>
In-Reply-To: <581817@nixpkgs.nixlore.dev>
References: <581817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581817#issuecomment-6564267559
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581817 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `3a21c169849dfe64f2b8ed86e6580c3b22d42559`

---
### `x86_64-linux`

  ⏩ 8 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.vllm
- python314Packages.kserve
- python314Packages.vllm
- tebreak
- vllm
- rembg
- python313Packages.torchrl

  ❌ 2 packages failed to build:

- python313Packages.flashinfer-jit-cache
- python314Packages.flashinfer-jit-cache

  ✅ 74 packages built:

- python313Packages.cuda-pathfinder
- python313Packages.cuda-bindings
- python313Packages.cupti-python
- python313Packages.cuda-core
- python313Packages.nvmath-python
- python313Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.nvidia-cutlass-dsl
- python313Packages.nccl4py
- python313Packages.nvidia-cudnn-frontend
- python313Packages.quack-kernels
- python313Packages.flash-attn-4
- python313Packages.nvidia-cutlass-operators
- python313Packages.tokenspeed-mla
- python313Packages.cuda-cccl
- python313Packages.tokenspeed-mla-bin
- python313Packages.nvidia-cutlass
- python313Packages.numba-cuda
- python313Packages.torch-bin
- python313Packages.torchvision-bin
- python313Packages.flashinfer-python
- python313Packages.cupy
- python314Packages.array-api-compat
- python313Packages.array-api-compat
- python313Packages.torchaudio-bin
- python314Packages.cuda-bindings
- python314Packages.cuda-pathfinder
- python314Packages.cuda-core
- python314Packages.cupy
- python313Packages.transformer-engine-pytorch
- python314Packages.cuda-cccl
- python314Packages.cupti-python
- python313Packages.pymatting
- backgroundremover
- python314Packages.nccl4py
- python314Packages.flashinfer-python
- python314Packages.nvidia-cudnn-frontend
- python313Packages.scikit-bio
- python314Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.transformer-engine
- python314Packages.pymatting
- python314Packages.quack-kernels
- python313Packages.rembg
- python314Packages.flash-attn-4
- python313Packages.transformer-engine-jax
- python314Packages.nvidia-cutlass
- python314Packages.numba-cuda
- python314Packages.nvmath-python
- python314Packages.tokenspeed-mla-bin
- python314Packages.scikit-bio
- python314Packages.tokenspeed-mla
- python313Packages.gymnasium
- python313Packages.pettingzoo
- python314Packages.nvidia-cutlass-operators
- python313Packages.minari
- python314Packages.rembg
- python314Packages.anndata
- python313Packages.anndata
- python313Packages.lerobot
- python314Packages.torch-bin
- python313Packages.ale-py
- python314Packages.torchaudio-bin
- python313Packages.stable-baselines3
- python314Packages.transformer-engine-pytorch
- python314Packages.torchvision-bin
- python313Packages.tianshou
- python314Packages.emerge
- python313Packages.scanpy
- python313Packages.emerge
- python314Packages.scanpy
- python313Packages.shimmy
- python313Packages.skrl
- alpaca
- python313Packages.vmas

---

python313Packages.flashinfer-jit-cache
<pre>    ^
  File &quot;/build/source/flashinfer/aot.py&quot;, line 1336, in compile_and_package_modules
    build_jit_specs(jit_specs, verbose=verbose, skip_prebuilt=skip_prebuilt)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/flashinfer/jit/core.py&quot;, line 853, in build_jit_specs
    run_ninja(
    ~~~~~~~~~^
        jit_env.FLASHINFER_JIT_DIR,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;6 lines&gt;...
        ),
        ^^
    )
    ^
  File &quot;/build/source/flashinfer/jit/cpp_ext.py&quot;, line 445, in run_ninja
    raise RuntimeError(msg) from e
RuntimeError: Ninja build failed.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
