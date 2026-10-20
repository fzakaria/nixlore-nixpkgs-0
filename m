From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cuda-bindings: fix build
Date: Tue, 20 Oct 2026 19:43:05 +0000
Message-ID: <576123.c6299823571@nixpkgs.nixlore.dev>
In-Reply-To: <576123@nixpkgs.nixlore.dev>
References: <576123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576123#issuecomment-6299823571
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576123 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `b6ad62df1305513f67beb59e2a9b477a897443cf`

---
### `x86_64-linux`

  ⏩ 8 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.vllm
- python313Packages.vllm-tt-plugin
- python314Packages.vllm
- tebreak
- vllm
- python313Packages.torchrl
- python314Packages.kserve

  ❌ 1 package failed to build:

- alpaca

  ✅ 70 packages built:

- python313Packages.cupy
- python313Packages.nvmath-python
- python313Packages.nvidia-cudnn-frontend
- python313Packages.nccl4py
- python313Packages.pymatting
- python313Packages.nvidia-cutlass-dsl
- python313Packages.cuda-bindings
- python313Packages.cuda-cccl
- python313Packages.flash-attn-4
- python313Packages.quack-kernels
- python313Packages.array-api-compat
- python313Packages.cuda-core
- python313Packages.cupti-python
- python313Packages.nvidia-cutlass
- python313Packages.torch-bin
- python313Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.numba-cuda
- python313Packages.torchaudio-bin
- python313Packages.rembg
- python313Packages.scikit-bio
- python313Packages.transformer-engine-pytorch
- python313Packages.tianshou
- python313Packages.tokenspeed-mla-bin
- python314Packages.cuda-bindings
- python313Packages.tokenspeed-mla
- python314Packages.cuda-cccl
- python314Packages.cupti-python
- python314Packages.cuda-core
- python314Packages.cupy
- python313Packages.torchvision-bin
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.nccl4py
- python313Packages.pettingzoo
- backgroundremover
- python314Packages.nvidia-cudnn-frontend
- python314Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cutlass-dsl-libs-base
- python314Packages.nvmath-python
- python314Packages.flash-attn-4
- python314Packages.quack-kernels
- python314Packages.nvidia-cutlass
- python314Packages.numba-cuda
- python314Packages.scikit-bio
- python314Packages.tokenspeed-mla
- python314Packages.tokenspeed-mla-bin
- python314Packages.torch-bin
- python314Packages.pymatting
- python313Packages.scanpy
- python314Packages.torchaudio-bin
- python314Packages.torchvision-bin
- python314Packages.transformer-engine-pytorch
- python313Packages.minari
- python313Packages.gymnasium
- rembg
- python313Packages.transformer-engine-jax
- python313Packages.skrl
- python313Packages.stable-baselines3
- python314Packages.flashinfer-python
- python314Packages.rembg
- python314Packages.scanpy
- python314Packages.emerge
- python313Packages.ale-py
- python313Packages.vmas
- python313Packages.transformer-engine
- python313Packages.anndata
- python313Packages.shimmy
- python313Packages.flashinfer-python
- python313Packages.emerge
- python313Packages.lerobot

---

alpaca
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/h7kgp0ljhvs7l2v57c0vc1595ig4gim9-alpaca-9.2.5/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/h7kgp0ljhvs7l2v57c0vc1595ig4gim9-alpaca-9.2.5
checking for references to /build/ in /nix/store/h7kgp0ljhvs7l2v57c0vc1595ig4gim9-alpaca-9.2.5...
patching script interpreter paths in /nix/store/h7kgp0ljhvs7l2v57c0vc1595ig4gim9-alpaca-9.2.5
/nix/store/h7kgp0ljhvs7l2v57c0vc1595ig4gim9-alpaca-9.2.5/bin/alpaca_search_provider: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/h7kgp0ljhvs7l2v57c0vc1595ig4gim9-alpaca-9.2.5/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/h7kgp0ljhvs7l2v57c0vc1595ig4gim9-alpaca-9.2.5/bin/alpaca_search_provider&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/zn3r9nllhmi06dv2nsmnm5g63ha43i8d-xdg-utils-1.2.1/bin:/nix/store/whknmkwj2a6smfk0gsk3dpdyfpli9c6n-ollama-0.40.4/bin</pre>
