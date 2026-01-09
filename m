From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] python3Packages.llvmlite: 0.45.0 -> 0.46.0; python3Packages.numba: 0.62.0 -> 0.63.1
Date: Fri, 09 Jan 2026 21:41:15 +0000
Message-ID: <478340.c3730661878@nixpkgs.nixlore.dev>
In-Reply-To: <478340@nixpkgs.nixlore.dev>
References: <478340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478340#issuecomment-3730661878
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478340`
Commit: `59407e7c9f74bf3764de7e133b3d9a678f2a2e2d`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- dbx
- dbx.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist

  :white_check_mark: 394 packages built:

- alpaca
- backgroundremover
- backgroundremover.dist
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- calibre
- dolfinx
- exo
- exo.dist
- home-assistant-component-tests.tami4
- lacus
- lacus.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- mlflow-server
- mlflow-server.dist
- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- newelle
- openai-whisper (python313Packages.openai-whisper)
- openai-whisper.dist (python313Packages.openai-whisper.dist)
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.apricot-select
- python312Packages.apricot-select.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.awkward
- python312Packages.awkward-pandas
- python312Packages.awkward-pandas.dist
- python312Packages.awkward.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.cppe
- python312Packages.cppe.dist
- python312Packages.dask-glm
- python312Packages.dask-glm.dist
- python312Packages.dask-ml
- python312Packages.dask-ml.dist
- python312Packages.datashader
- python312Packages.datashader.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.fast-array-utils
- python312Packages.fast-array-utils.dist
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.fenics-ffcx
- python312Packages.fenics-ffcx.dist
- python312Packages.galois
- python312Packages.galois.dist
- python312Packages.gumath
- python312Packages.gumath.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.hyppo
- python312Packages.hyppo.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.llvmlite
- python312Packages.llvmlite.dist
- python312Packages.loompy
- python312Packages.loompy.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.miasm
- python312Packages.miasm.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.numba
- python312Packages.numba-scipy
- python312Packages.numba-scipy.dist
- python312Packages.numba.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.numbagg
- python312Packages.numbagg.dist
- python312Packages.numpy-groupies
- python312Packages.numpy-groupies.dist
- python312Packages.openai-whisper
- python312Packages.openai-whisper.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.pomegranate
- python312Packages.pomegranate.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pygmo
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pymatting
- python312Packages.pymatting.dist
- python312Packages.pymoo
- python312Packages.pymoo.dist
- python312Packages.pynndescent
- python312Packages.pynndescent.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pyscf
- python312Packages.pyscf.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.scanpy
- python312Packages.scanpy.dist
- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.scipp
- python312Packages.scipp.dist
- python312Packages.shap
- python312Packages.shap.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.simple-dftd3
- python312Packages.simple-dftd3.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.sparse
- python312Packages.sparse.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.stumpy
- python312Packages.stumpy.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python312Packages.trackpy
- python312Packages.trackpy.dist
- python312Packages.tsfresh
- python312Packages.tsfresh.dist
- python312Packages.umap-learn
- python312Packages.umap-learn.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- python312Packages.ydata-profiling
- python312Packages.ydata-profiling.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.apricot-select
- python313Packages.apricot-select.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.awkward
- python313Packages.awkward-pandas
- python313Packages.awkward-pandas.dist
- python313Packages.awkward.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
- python313Packages.cppe
- python313Packages.cppe.dist
- python313Packages.dask-glm
- python313Packages.dask-glm.dist
- python313Packages.dask-ml
- python313Packages.dask-ml.dist
- python313Packages.datashader
- python313Packages.datashader.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.fast-array-utils
- python313Packages.fast-array-utils.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.fenics-ffcx
- python313Packages.fenics-ffcx.dist
- python313Packages.galois
- python313Packages.galois.dist
- python313Packages.gumath
- python313Packages.gumath.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.llvmlite
- python313Packages.llvmlite.dist
- python313Packages.loompy
- python313Packages.loompy.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.numba
- python313Packages.numba-scipy
- python313Packages.numba-scipy.dist
- python313Packages.numba.dist
- python313Packages.numbaWithCuda
- python313Packages.numbaWithCuda.dist
- python313Packages.numbagg
- python313Packages.numbagg.dist
- python313Packages.numpy-groupies
- python313Packages.numpy-groupies.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.pomegranate
- python313Packages.pomegranate.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pygmo
- python313Packages.pymatting
- python313Packages.pymatting.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pynndescent
- python313Packages.pynndescent.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyscf
- python313Packages.pyscf.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.scipp
- python313Packages.scipp.dist
- python313Packages.shap
- python313Packages.shap.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.sparse
- python313Packages.sparse.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.stumpy
- python313Packages.stumpy.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.trackpy
- python313Packages.trackpy.dist
- python313Packages.tsfresh
- python313Packages.tsfresh.dist
- python313Packages.umap-learn
- python313Packages.umap-learn.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- python313Packages.ydata-profiling
- python313Packages.ydata-profiling.dist
- rembg
- rembg.dist
- supergee
- tts
- tts.dist
- unbook
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python312Packages.ax-platform
<pre>adding &#x27;website/static/img/dice-solid.svg&#x27;
adding &#x27;website/static/img/favicon.png&#x27;
adding &#x27;website/static/img/meta_opensource_logo_negative.svg&#x27;
adding &#x27;website/static/img/oss_logo.png&#x27;
adding &#x27;website/static/img/th-large-solid.svg&#x27;
adding &#x27;website/static/img/favicon/favicon.ico&#x27;
adding &#x27;website/static/js/plotUtils.js&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/METADATA&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/WHEEL&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/top_level.txt&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ax_platform-1.2.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ax_platform-1.2.0-py3-none-any.whl
  - botorch&lt;0.16.1dev9999,&gt;=0.16.0 not satisfied by version 0.16.1</pre>
