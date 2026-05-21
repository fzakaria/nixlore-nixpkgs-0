From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CoreML support on Darwin
Date: Thu, 21 May 2026 09:41:46 +0000
Message-ID: <522215.c4506841469@nixpkgs.nixlore.dev>
In-Reply-To: <522215@nixpkgs.nixlore.dev>
References: <522215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522215#issuecomment-4506841469
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522215`
Commit: `49c1b2ee83100c9cbff901dd03d3d8d248790612`

---
### `aarch64-darwin`

  :x: 64 packages failed to build:

- colmap
- deface
- deface.dist
- exo
- exo.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- maa-assistant-arknights
- maa-cli
- openseeface
- python313Packages.amd-quark
- python313Packages.amd-quark.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.sherpa-onnx
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- ultralytics (python313Packages.ultralytics)
- ultralytics.dist (python313Packages.ultralytics.dist)
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.amd-quark
- python314Packages.amd-quark.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rapidocr-onnxruntime.dist
- python314Packages.rapidocr.dist
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.sherpa-onnx
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- rembg
- rembg.dist
- sherpa-onnx
- sherpa-onnx.python
- unstructured-api
- vtk_9_6
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 85 packages built:

- hns
- hns.dist
- lacus
- lacus.dist
- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- markitdown-mcp
- markitdown-mcp.dist
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- piper-phonemize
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
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.minisbd
- python313Packages.minisbd.dist
- python313Packages.onnx-asr
- python313Packages.onnx-asr.dist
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
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python314Packages.chromadb
- python314Packages.chromadb.dist
- python314Packages.fastembed
- python314Packages.fastembed.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.gliner
- python314Packages.gliner.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.magika
- python314Packages.magika.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.minisbd
- python314Packages.minisbd.dist
- python314Packages.onnx-asr
- python314Packages.onnx-asr.dist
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
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- rabbit-ng
- rabbit-ng.dist
- rapidraw
- seagoat
- seagoat.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `aarch64-darwin`

colmap
<pre>	  7 - controllers/feature_matching_test (Subprocess aborted)
	  8 - controllers/feature_matching_utils_test (Subprocess aborted)
	  9 - controllers/global_pipeline_test (Subprocess aborted)
	 10 - controllers/base_option_manager_test (Subprocess aborted)
	 11 - controllers/option_manager_test (Subprocess aborted)
	 12 - controllers/rotation_averaging_test (Subprocess aborted)
	 13 - controllers/reconstruction_clustering_test (Subprocess aborted)
	 14 - controllers/undistorters_test (Subprocess aborted)
	 15 - controllers/matcher_cache_test (Subprocess aborted)
	 16 - controllers/pairing_test (Subprocess aborted)
	 47 - feature/aliked_test (Subprocess aborted)
	 48 - feature/onnx_matchers_test (Subprocess aborted)
	 49 - feature/extractor_test (Subprocess aborted)
	 50 - feature/index_test (Subprocess aborted)
	 51 - feature/matcher_test (Subprocess aborted)
	 52 - feature/utils_test (Subprocess aborted)
	 53 - feature/sift_test (Subprocess aborted)
	114 - scene/reconstruction_pruning_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

sherpa-onnx
<pre>	 10 - stack-test (Subprocess aborted)
	 11 - text-utils-test (Subprocess aborted)
	 12 - text2token-test (Subprocess aborted)
	 13 - transpose-test (Subprocess aborted)
	 14 - unbind-test (Subprocess aborted)
	 15 - utfcpp-test (Subprocess aborted)
	 16 - wave-reader-test (Subprocess aborted)
	 17 - sentence-piece-tokenizer-test (Subprocess aborted)
	 18 - piper-phonemize-test (Subprocess aborted)
	 19 - fast-clustering-test (Subprocess aborted)
	 20 - speaker-embedding-manager-test (Subprocess aborted)
	 21 - test_fast_clustering_py (Failed)
	 22 - test_feature_extractor_config_py (Failed)
	 23 - test_keyword_spotter_py (Failed)
	 24 - test_offline_recognizer_py (Failed)
	 25 - test_online_recognizer_py (Failed)
	 26 - test_online_transducer_model_config_py (Failed)
	 27 - test_speaker_recognition_py (Failed)
	 28 - test_text2token_py (Failed)
Errors while running CTest</pre>
