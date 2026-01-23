From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: only set NIX_LDFLAGS on linux
Date: Fri, 23 Jan 2026 06:44:08 +0000
Message-ID: <482865.c3788587003@nixpkgs.nixlore.dev>
In-Reply-To: <482865@nixpkgs.nixlore.dev>
References: <482865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482865#issuecomment-3788587003
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482865`
Commit: `1b531804ce4d912afb36f555a69e7ab5c8abd464`

---
### `x86_64-darwin`

  :x: 106 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- babeldoc
- babeldoc.dist
- deface
- deface.dist
- lacus
- lacus.dist
- maa-assistant-arknights
- maa-cli
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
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
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.fastembed
- python314Packages.fastembed.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.gliner
- python314Packages.gliner.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.piper-phonemize
- python314Packages.piper-phonemize.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- rembg
- rembg.dist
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

  :white_check_mark: 36 packages built:

- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- openseeface
- piper-phonemize
- piper-tts
- piper-tts.dist
- python313Packages.onnx-ir
- python313Packages.onnx-ir.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.onnxscript
- python313Packages.onnxscript.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python314Packages.magika
- python314Packages.magika.dist
- python314Packages.onnx-ir
- python314Packages.onnx-ir.dist
- python314Packages.onnxruntime
- python314Packages.onnxruntime.dist
- python314Packages.onnxscript
- python314Packages.onnxscript.dist
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rapidocr-onnxruntime.dist
- python314Packages.rapidocr.dist
- rapidraw
- wyoming-piper
- wyoming-piper.dist

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- exo
- exo.dist
- maa-assistant-arknights
- maa-cli
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist

  :white_check_mark: 130 packages built:

- deface
- deface.dist
- lacus
- lacus.dist
- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- openseeface
- piper-phonemize
- piper-tts
- piper-tts.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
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
- python313Packages.onnx-ir
- python313Packages.onnx-ir.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.onnxscript
- python313Packages.onnxscript.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.fastembed
- python314Packages.fastembed.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.gliner
- python314Packages.gliner.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.magika
- python314Packages.magika.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.onnx-ir
- python314Packages.onnx-ir.dist
- python314Packages.onnxruntime
- python314Packages.onnxruntime.dist
- python314Packages.onnxscript
- python314Packages.onnxscript.dist
- python314Packages.piper-phonemize
- python314Packages.piper-phonemize.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rapidocr-onnxruntime.dist
- python314Packages.rapidocr.dist
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- rapidraw
- rembg
- rembg.dist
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

Error logs: `x86_64-darwin`

python313Packages.piper-phonemize
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/1v4j3j549y2scjrkpwcq6fl4r7wh6vgl-python3.13-piper-phonemize-2023.11.14-4/lib/python3.13/site-packages/piper_phonemize/__init__.py&quot;, line 6, in &lt;module&gt;
    from piper_phonemize_cpp import (
    ...&lt;8 lines&gt;...
    )
ImportError: dlopen(/nix/store/1v4j3j549y2scjrkpwcq6fl4r7wh6vgl-python3.13-piper-phonemize-2023.11.14-4/lib/python3.13/site-packages/piper_phonemize_cpp.cpython-313-darwin.so, 0x0002): Library not loaded: @rpath/libonnxruntime.1.23.2.dylib
  Referenced from: &lt;D78E85C4-BBFF-313F-AED6-4B7C41FCCCBC&gt; /nix/store/1v4j3j549y2scjrkpwcq6fl4r7wh6vgl-python3.13-piper-phonemize-2023.11.14-4/lib/python3.13/site-packages/piper_phonemize_cpp.cpython-313-darwin.so
  Reason: no LC_RPATH&#x27;s found</pre>

python314Packages.piper-phonemize
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/gx7gwd7bsimjvwhdi7xw8d6ylbwlrq4q-python3.14-piper-phonemize-2023.11.14-4/lib/python3.14/site-packages/piper_phonemize/__init__.py&quot;, line 6, in &lt;module&gt;
    from piper_phonemize_cpp import (
    ...&lt;8 lines&gt;...
    )
ImportError: dlopen(/nix/store/gx7gwd7bsimjvwhdi7xw8d6ylbwlrq4q-python3.14-piper-phonemize-2023.11.14-4/lib/python3.14/site-packages/piper_phonemize_cpp.cpython-314-darwin.so, 0x0002): Library not loaded: @rpath/libonnxruntime.1.23.2.dylib
  Referenced from: &lt;972894B5-DD6A-3328-A1F3-A4A70490C816&gt; /nix/store/gx7gwd7bsimjvwhdi7xw8d6ylbwlrq4q-python3.14-piper-phonemize-2023.11.14-4/lib/python3.14/site-packages/piper_phonemize_cpp.cpython-314-darwin.so
  Reason: no LC_RPATH&#x27;s found</pre>

python314Packages.ultralytics
<pre>4.39s call     tests/test_python.py::test_model_profile
3.25s call     tests/test_python.py::test_classify_transforms_train[None-0.0-False]
3.03s call     tests/test_python.py::test_track_stream[yolo26n-pose.pt]
0.53s call     tests/test_python.py::test_model_forward
0.08s call     tests/test_python.py::test_nn_modules_block
0.04s call     tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.04s call     tests/test_python.py::test_nn_modules_conv
0.02s call     tests/test_python.py::test_track_stream[yolo26n-obb.pt]
0.01s call     tests/test_python.py::test_track_stream[yolo26n-seg.pt]
0.01s call     tests/test_python.py::test_classify_transforms_train[randaugment-0.5-True]
0.01s call     tests/test_python.py::test_classify_transforms_train[autoaugment-0.0-True]
0.01s setup    tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.01s setup    tests/test_python.py::test_classify_transforms_train[None-0.0-False]

(13 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_python.py::test_track_stream[yolo26n-pose.pt] - ConnectionError: ❌  Download failure for https://github.com/ultralytics/assets/releases/download/v8.4.0/yolo26n-pose.pt. Retry limit reached. &lt;urlopen error [Errno 50] Network is down&gt;
FAILED tests/test_python.py::test_track_stream[yolo26n-seg.pt] - ConnectionError: ❌  Download failure for https://github.com/ultralytics/assets/releases/download/v8.4.0/yolo26n-seg.pt. Retry limit reached. &lt;urlopen error [Errno 50] Network is down&gt;
FAILED tests/test_python.py::test_track_stream[yolo26n-obb.pt] - ConnectionError: ❌  Download failure for https://github.com/ultralytics/assets/releases/download/v8.4.0/yolo26n-obb.pt. Retry limit reached. &lt;urlopen error [Errno 50] Network is down&gt;
====== 3 failed, 19 passed, 2 skipped, 48 deselected in 64.26s (0:01:04) =======</pre>
