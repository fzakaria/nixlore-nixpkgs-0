From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: use --compile-no-warning-as-error for clang&ROCm
Date: Sun, 09 Nov 2025 06:09:19 +0000
Message-ID: <459965.c3507563457@nixpkgs.nixlore.dev>
In-Reply-To: <459965@nixpkgs.nixlore.dev>
References: <459965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459965#issuecomment-3507563457
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459965`
Commit: `e900cba510adc88dead120a7f2e32806dc7e9518`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist

  :white_check_mark: 136 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- deface
- deface.dist
- lacus
- lacus.dist
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- openseeface
- piper-phonemize
- piper-tts
- piper-tts.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gliner
- python312Packages.gliner.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.magika
- python312Packages.magika.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.rapidocr
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.rapidocr.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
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
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rapidraw
- seagoat
- seagoat.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `aarch64-darwin`

python312Packages.ultralytics
<pre>: ━━━━━━━━━━━━ 552.3KB 22.8MB/s 0.0s
============================= slowest 30 durations =============================
9.82s call     tests/test_python.py::test_track_stream[yolo11n-seg.pt]
9.50s call     tests/test_python.py::test_track_stream[yolo11n-pose.pt]
8.11s call     tests/test_python.py::test_track_stream[yolo11n-obb.pt]
7.85s call     tests/test_python.py::test_track_stream[yolo11n.pt]
7.29s call     tests/test_python.py::test_track_stream[yolo11n-grayscale.pt]
2.35s call     tests/test_python.py::test_train_ndjson
2.09s call     tests/test_python.py::test_data_converter
2.04s call     tests/test_python.py::test_data_utils
0.52s call     tests/test_python.py::test_model_profile
0.13s call     tests/test_python.py::test_model_forward
0.01s setup    tests/test_python.py::test_track_stream[yolo11n-cls.pt]
0.01s call     tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.01s call     tests/test_python.py::test_nn_modules_block

(17 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_python.py::test_train_ndjson - RuntimeError: Dataset &#x27;https://github.com/ultralytics/assets/releases/download/v0.0.0/coco8-ndjson.ndjson&#x27; error ❌ No module named &#x27;aiohttp&#x27;
=========== 1 failed, 22 passed, 2 skipped, 47 deselected in 50.35s ============</pre>

python313Packages.gliner
<pre>  File &quot;/nix/store/ij78clg6vc1ggnlc1grba4dxagxargz8-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/_script.py&quot;, line 1437, in script
    ret = _script_impl(
        obj=obj,
    ...&lt;3 lines&gt;...
        example_inputs=example_inputs,
    )
  File &quot;/nix/store/ij78clg6vc1ggnlc1grba4dxagxargz8-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/_script.py&quot;, line 1205, in _script_impl
    ast = get_jit_def(obj, obj.__name__)
  File &quot;/nix/store/ij78clg6vc1ggnlc1grba4dxagxargz8-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/frontend.py&quot;, line 333, in get_jit_def
    parsed_def = parse_def(fn) if not isinstance(fn, _ParsedDef) else fn
                 ~~~~~~~~~^^^^
  File &quot;/nix/store/ij78clg6vc1ggnlc1grba4dxagxargz8-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/_sources.py&quot;, line 127, in parse_def
    py_ast = ast.parse(dedent_src)
  File &quot;/nix/store/s7ik6dazn4nd2jdg9l36qf5q0z18sjyk-python3-3.13.8/lib/python3.13/ast.py&quot;, line 50, in parse
    return compile(source, filename, mode, flags,
                   _feature_version=feature_version, optimize=optimize)
  File &quot;&lt;unknown&gt;&quot;, line 3
    def c2p_dynamic_expand(c2p_pos, query_layer, relative_pos):
                                                               ^
IndentationError: expected an indented block after function definition on line 3</pre>

python313Packages.ultralytics
<pre>11.33s call     tests/test_python.py::test_track_stream[yolo11n-pose.pt]
11.22s call     tests/test_python.py::test_track_stream[yolo11n-obb.pt]
9.70s call     tests/test_python.py::test_track_stream[yolo11n.pt]
2.59s call     tests/test_python.py::test_train_ndjson
2.19s call     tests/test_python.py::test_data_utils
2.00s call     tests/test_python.py::test_data_converter
0.56s call     tests/test_python.py::test_model_profile
0.14s call     tests/test_python.py::test_model_forward
0.01s call     tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.01s call     tests/test_python.py::test_nn_modules_block
0.01s setup    tests/test_python.py::test_track_stream[yolo11n-cls.pt]
0.01s call     tests/test_python.py::test_classify_transforms_train[randaugment-0.5-True]
0.01s call     tests/test_python.py::test_classify_transforms_train[autoaugment-0.0-True]
0.01s call     tests/test_python.py::test_classify_transforms_train[None-0.0-False]

(14 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_python.py::test_train_ndjson - RuntimeError: Dataset &#x27;https://github.com/ultralytics/assets/releases/download/v0.0.0/coco8-ndjson.ndjson&#x27; error ❌ No module named &#x27;aiohttp&#x27;
====== 1 failed, 22 passed, 2 skipped, 47 deselected in 64.73s (0:01:04) =======
: ━━━━━━━━━━━━ 552.3KB 14.2MB/s 0.0s</pre>
