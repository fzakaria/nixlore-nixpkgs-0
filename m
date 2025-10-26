From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: add ROCm support
Date: Sun, 26 Oct 2025 22:20:44 +0000
Message-ID: <454399.c3448968203@nixpkgs.nixlore.dev>
In-Reply-To: <454399@nixpkgs.nixlore.dev>
References: <454399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454399#issuecomment-3448968203
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454399 --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package-regex python312Packages.*`
Commit: `e72841adec39fa81c989775f75016234e8fcd851`

---
### `x86_64-linux`

  :fast_forward: 39 packages marked as broken and skipped:

- docling
- docling-serve
- docling-serve.dist
- docling.dist
- local-ai
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-serve
- python313Packages.docling-serve.dist
- python313Packages.docling.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.oryx
- python313Packages.oryx.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist

  :x: 50 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- exo
- exo.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- newelle
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- wivrn

  :white_check_mark: 149 packages built:

- adoptopenjdk-icedtea-web
- aitrack
- calibre
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- crow-translate
- deface
- deface.dist
- envision
- firefox
- firefox-beta
- firefox-beta-unwrapped
- firefox-beta-unwrapped.debug
- firefox-beta-unwrapped.symbols
- firefox-devedition
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.debug
- firefox-devedition-unwrapped.symbols
- firefox-mobile
- firefox-unwrapped
- firefox-unwrapped.debug
- firefox-unwrapped.symbols
- firefoxpwa
- frigate
- home-assistant-component-tests.tami4
- ieda
- immich-machine-learning
- immich-machine-learning.dist
- lacus
- lacus.dist
- librewolf
- librewolf-unwrapped
- librewolf-unwrapped.debug
- livecaptions
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- monado
- nixpkgs-manual
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- open-webui
- open-webui.dist
- openseeface
- opentrack
- owocr
- owocr.dist
- piper-phonemize
- piper-tts
- piper-tts.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rapidraw
- rembg
- rembg.dist
- seagoat
- seagoat.dist
- sitespeed-io
- thunderbird (thunderbird-latest)
- thunderbird-latest-unwrapped
- thunderbird-latest-unwrapped.debug
- thunderbird-latest-unwrapped.symbols
- unbook
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python313Packages.gliner
<pre>  File &quot;/nix/store/3gc19196lmy0qq8fm8p3gdjhqj80pmab-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/jit/_script.py&quot;, line 1443, in script
    ret = _script_impl(
        obj=obj,
    ...&lt;3 lines&gt;...
        example_inputs=example_inputs,
    )
  File &quot;/nix/store/3gc19196lmy0qq8fm8p3gdjhqj80pmab-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/jit/_script.py&quot;, line 1211, in _script_impl
    ast = get_jit_def(obj, obj.__name__)
  File &quot;/nix/store/3gc19196lmy0qq8fm8p3gdjhqj80pmab-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/jit/frontend.py&quot;, line 341, in get_jit_def
    parsed_def = parse_def(fn) if not isinstance(fn, _ParsedDef) else fn
                 ~~~~~~~~~^^^^
  File &quot;/nix/store/3gc19196lmy0qq8fm8p3gdjhqj80pmab-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/_sources.py&quot;, line 127, in parse_def
    py_ast = ast.parse(dedent_src)
  File &quot;/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/ast.py&quot;, line 50, in parse
    return compile(source, filename, mode, flags,
                   _feature_version=feature_version, optimize=optimize)
  File &quot;&lt;unknown&gt;&quot;, line 3
    def c2p_dynamic_expand(c2p_pos, query_layer, relative_pos):
                                                               ^
IndentationError: expected an indented block after function definition on line 3</pre>

python313Packages.tinygrad
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rasdxlxdvfp706ia5qgyv6cwqyfdv803-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tinygrad/viz/serve.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/7lr0szshk1w6gbwxpmfhii94bpgjcv0c-fix-dlopen-cuda.patch
patching file tinygrad/runtime/autogen/cuda.py
patching file tinygrad/runtime/autogen/nvrtc.py
substitute(): ERROR: file &#x27;tinygrad/runtime/support/compiler_hip.py&#x27; does not exist</pre>

wivrn
<pre>    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  /nix/store/r5kzs0r6nlbh8pyaj5vzq8yacvq7l6nm-qcoro-0.12.0-dev/lib/cmake/QCoro6Qml/QCoro6QmlConfig.cmake:34 (include)
  /nix/store/r5kzs0r6nlbh8pyaj5vzq8yacvq7l6nm-qcoro-0.12.0-dev/lib/cmake/QCoro6/QCoro6Config.cmake:25 (find_package)
  CMakeLists.txt:159 (find_package)

-- Generating done (0.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    FETCHCONTENT_FULLY_DISCONNECTED
    QT_OPTIONAL_TOOLS_PATH

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
