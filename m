From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonargparse: 4.49.0 -> 4.50.0
Date: Thu, 30 Jul 2026 22:14:50 +0000
Message-ID: <545743.c5136818286@nixpkgs.nixlore.dev>
In-Reply-To: <545743@nixpkgs.nixlore.dev>
References: <545743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545743#issuecomment-5136818286
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545743`
Commit: `f5ddb9ff4abe8cc685ecf8459d52a58eab3825c2`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm

  :x: 11 packages failed to build:

- python313Packages.crawl4ai
- python313Packages.daft
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.mace-torch
- python314Packages.crawl4ai
- python314Packages.daft
- python314Packages.finetuning-scheduler
- python314Packages.mace-torch
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 58 packages built:

- aider-chat-full
- aider-chat-with-help
- calibre
- convertx
- music-assistant
- open-webui
- piper-tts
- python313Packages.beat-this
- python313Packages.encodec
- python313Packages.executorch
- python313Packages.fastmri
- python313Packages.jsonargparse
- python313Packages.langchain-huggingface
- python313Packages.lightning
- python313Packages.lightning-utilities
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.pyannote-audio
- python313Packages.pytorch-lightning
- python313Packages.sentence-transformers
- python313Packages.silero-vad
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.torchmd-net
- python313Packages.torchmetrics
- python313Packages.txtai
- python313Packages.whisperx
- python314Packages.beat-this
- python314Packages.encodec
- python314Packages.fastmri
- python314Packages.jsonargparse
- python314Packages.langchain-huggingface
- python314Packages.lightning
- python314Packages.lightning-utilities
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.pyannote-audio
- python314Packages.pytorch-lightning
- python314Packages.sentence-transformers
- python314Packages.silero-vad
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.torchmd-net
- python314Packages.torchmetrics
- python314Packages.txtai
- python314Packages.whisperx
- unbook
- whisper-ctranslate2
- whisperx
- wyoming-piper

---

Error logs: `x86_64-linux`

python313Packages.daft
<pre>   Compiling daft-functions-binary v0.7.14 (/build/source/src/daft-functions-binary)
   Compiling tikv-jemalloc-ctl v0.6.1
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling tikv-jemallocator v0.6.1
   Compiling daft-geo v0.7.14 (/build/source/src/daft-geo)
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 40m 09s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 40 minutes 27 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

python313Packages.finetuning-scheduler
<pre>checking for references to /build/ in /nix/store/xj9mb90afkqjp01x0snif79qr6c3c60w-python3.13-finetuning-scheduler-2.10.0.post0-dist...
patching script interpreter paths in /nix/store/xj9mb90afkqjp01x0snif79qr6c3c60w-python3.13-finetuning-scheduler-2.10.0.post0-dist
Rewriting #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/bin/python3.13 to #!/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14
wrapping `/nix/store/n42ry164sl255qp8q1y9gbw2n2a05z0c-python3.13-finetuning-scheduler-2.10.0.post0/bin/toggle-lightning-mode&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: finetuning_scheduler
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;finetuning-scheduler&#x27; derivation has version &#x27;2.10.0.post0&#x27; but .dist-info/METADATA specifies version &#x27;2.10.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.gluonts
<pre>adding &#x27;gluonts/zebras/_util.py&#x27;
adding &#x27;gluonts/zebras/schema.py&#x27;
adding &#x27;gluonts-0.16.3.dist-info/licenses/LICENSE&#x27;
adding &#x27;gluonts-0.16.3.dist-info/METADATA&#x27;
adding &#x27;gluonts-0.16.3.dist-info/WHEEL&#x27;
adding &#x27;gluonts-0.16.3.dist-info/entry_points.txt&#x27;
adding &#x27;gluonts-0.16.3.dist-info/top_level.txt&#x27;
adding &#x27;gluonts-0.16.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built gluonts-0.16.3-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gluonts-0.16.3...OK
Repacking wheel as ./gluonts-0.16.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gluonts-0.16.3-py3-none-any.whl
  - pandas&lt;3,&gt;=1.0 not satisfied by version 3.0.4</pre>

python314Packages.daft
<pre>   Compiling daft-functions-serde v0.0.0 (/build/source/src/daft-functions-serde)
   Compiling daft-functions-binary v0.7.14 (/build/source/src/daft-functions-binary)
   Compiling tikv-jemalloc-ctl v0.6.1
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling tikv-jemallocator v0.6.1
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 41m 11s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 41 minutes 32 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

python314Packages.finetuning-scheduler
<pre>checking for references to /build/ in /nix/store/3kvz9yhlmdqyv44zqn10pa837897wjgi-python3.14-finetuning-scheduler-2.10.0.post0-dist...
patching script interpreter paths in /nix/store/3kvz9yhlmdqyv44zqn10pa837897wjgi-python3.14-finetuning-scheduler-2.10.0.post0-dist
Rewriting #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 to #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6
wrapping `/nix/store/ffvp3zlbykwma2wnkkchx7r4f0rg55m4-python3.14-finetuning-scheduler-2.10.0.post0/bin/toggle-lightning-mode&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: finetuning_scheduler
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;finetuning-scheduler&#x27; derivation has version &#x27;2.10.0.post0&#x27; but .dist-info/METADATA specifies version &#x27;2.10.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
