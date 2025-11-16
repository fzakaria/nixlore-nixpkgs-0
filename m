From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: remove obsolete instances of darwinMinVersionHook
Date: Sun, 16 Nov 2025 11:18:37 +0000
Message-ID: <462019.c3538547732@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019#issuecomment-3538547732
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462019`
Commit: `d8601ebfd374fd54615190e729979ccca6a92628`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 125 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- av1an
- av1an-unwrapped
- deface
- deface.dist
- dolfinx
- gnomeExtensions.drop-down-terminal
- lacus
- lacus.dist
- mlterm (mlterm-wayland)
- piper-tts
- piper-tts.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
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
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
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
- python313Packages.pypasser
- python313Packages.pypasser.dist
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
- seagoat
- seagoat.dist
- unstructured-api
- vapoursynth-editor
- vapoursynth-nnedi3
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-piper
- wyoming-piper.dist

  :white_check_mark: 103 packages built:

- appvm
- capypdf
- capypdf.dev
- cherrytree
- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- geany-with-vte
- germinal
- gnome-console
- gtkd
- hfinger
- hfinger.dist
- ivyterm
- keepassxc
- kermit-terminal
- kermit-terminal.man
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- mvfst
- mvfst.bin
- mvfst.dev
- neovim-gtk
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- openseeface
- orbiton
- piper-phonemize
- python312Packages.magika
- python312Packages.magika.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.pywatchman
- python312Packages.pywatchman.dist
- python312Packages.rapidocr
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.rapidocr.dist
- python312Packages.vapoursynth
- python312Packages.vapoursynth.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.vapoursynth
- python313Packages.vapoursynth.dist
- rapidraw
- remmina
- rs-git-fsmonitor
- seabird
- signalbackup-tools
- termite (termite-unwrapped)
- termite.terminfo (termite-unwrapped.terminfo)
- termshark
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- vapoursynth
- vapoursynth-bestsource
- vapoursynth-bestsource.dev
- vapoursynth-mvtools
- vapoursynth-znedi3
- virt-manager
- virt-viewer
- vte
- vte-gtk4
- vte-gtk4.dev
- vte-gtk4.devdoc
- vte.dev
- vte.devdoc
- wangle
- wangle.dev
- watchman
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)
- zed-editor
- zed-editor.remote_server

---

Error logs: `aarch64-darwin`

av1an-unwrapped
<pre>  cargo:rustc-check-cfg=cfg(feature, values(&quot;ffmpeg_6_1&quot;))
  cargo:check_ffmpeg_6_1=true
  cargo:rustc-cfg=feature=&quot;ffmpeg_6_1&quot;
  cargo:ffmpeg_6_1=true
  cargo:rustc-check-cfg=cfg(feature, values(&quot;ffmpeg_7_0&quot;))
  cargo:check_ffmpeg_7_0=true
  cargo:rustc-cfg=feature=&quot;ffmpeg_7_0&quot;
  cargo:ffmpeg_7_0=true
  cargo:rustc-check-cfg=cfg(feature, values(&quot;ffmpeg_7_1&quot;))
  cargo:check_ffmpeg_7_1=true
  cargo:rustc-cfg=feature=&quot;ffmpeg_7_1&quot;
  cargo:ffmpeg_7_1=true

  --- stderr
  fatal error: &#x27;/usr/include/libavcodec/avfft.h&#x27; file not found

  thread &#x27;main&#x27; panicked at /nix/var/nix/builds/nix-build-av1an-unwrapped-0.4.4.drv-0/b/av1an-unwrapped-0.4.4-vendor/ffmpeg-sys-the-third-3.0.0+ffmpeg-7.1/build.rs:1009:10:
  Unable to generate bindings: ClangDiagnostic(&quot;fatal error: &#x27;/usr/include/libavcodec/avfft.h&#x27; file not found\n&quot;)
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

mlterm
<pre>      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_loader_write&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new_from_data&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new_from_file&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_new_from_stream&quot;, referenced from:
      _gdk_pixbuf_new_from in gdk-pixbuf.o
  &quot;_gdk_pixbuf_save&quot;, referenced from:
      _main in gdk-pixbuf.o
  &quot;_gdk_pixbuf_scale_simple&quot;, referenced from:
      _main in gdk-pixbuf.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:67: mlimgloader] Fehler 1
make[1]: Verzeichnis „/nix/var/nix/builds/nix-build-mlterm-3.9.4.drv-0/b/source/tool/mlimgloader“ wird verlassen
make: *** [Makefile:8: all] Fehler 2</pre>

python312Packages.ultralytics
<pre>20.17s call     tests/test_python.py::test_track_stream[yolo11n.pt]
11.52s call     tests/test_python.py::test_track_stream[yolo11n-grayscale.pt]
9.21s call     tests/test_python.py::test_track_stream[yolo11n-pose.pt]
8.47s call     tests/test_python.py::test_track_stream[yolo11n-obb.pt]
4.32s call     tests/test_python.py::test_data_utils
2.98s call     tests/test_python.py::test_model_profile
2.81s call     tests/test_python.py::test_train_ndjson
2.26s call     tests/test_python.py::test_data_converter
0.42s call     tests/test_python.py::test_model_forward
0.09s setup    tests/test_python.py::test_track_stream[yolo11n-cls.pt]
0.02s call     tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.01s call     tests/test_python.py::test_nn_modules_block
0.01s call     tests/test_python.py::test_classify_transforms_train[None-0.0-False]
0.01s call     tests/test_python.py::test_classify_transforms_train[randaugment-0.5-True]
0.01s call     tests/test_python.py::test_classify_transforms_train[autoaugment-0.0-True]

(14 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_python.py::test_train_ndjson - RuntimeError: Dataset &#x27;https://github.com/ultralytics/assets/releases/download/v0.0.0/coco8-ndjson.ndjson&#x27; error ❌ No module named &#x27;aiohttp&#x27;
====== 1 failed, 22 passed, 2 skipped, 47 deselected in 111.28s (0:01:51) ======</pre>

python313Packages.ultralytics
<pre>17.64s call     tests/test_python.py::test_track_stream[yolo11n.pt]
11.55s call     tests/test_python.py::test_track_stream[yolo11n-grayscale.pt]
9.04s call     tests/test_python.py::test_track_stream[yolo11n-pose.pt]
8.13s call     tests/test_python.py::test_track_stream[yolo11n-obb.pt]
4.07s call     tests/test_python.py::test_model_profile
3.47s call     tests/test_python.py::test_data_utils
2.80s call     tests/test_python.py::test_train_ndjson
2.22s call     tests/test_python.py::test_data_converter
0.94s call     tests/test_python.py::test_model_forward
0.17s setup    tests/test_python.py::test_track_stream[yolo11n-cls.pt]
0.02s call     tests/test_python.py::test_track_stream[yolo11n-cls.pt]
0.01s call     tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.01s call     tests/test_python.py::test_nn_modules_block
0.01s call     tests/test_python.py::test_classify_transforms_train[None-0.0-False]
0.01s call     tests/test_python.py::test_classify_transforms_train[randaugment-0.5-True]

(14 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_python.py::test_train_ndjson - RuntimeError: Dataset &#x27;https://github.com/ultralytics/assets/releases/download/v0.0.0/coco8-ndjson.ndjson&#x27; error ❌ No module named &#x27;aiohttp&#x27;
====== 1 failed, 22 passed, 2 skipped, 47 deselected in 102.31s (0:01:42) ======</pre>

vapoursynth-nnedi3
<pre>checking if clang++ supports -c -o file.o... (cached) yes
checking whether the clang++ linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin24.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking for library containing sqrt... none required
checking pkg-config is at least version 0.9.0... yes
checking for vapoursynth... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash
  CXX      src/nnedi3.lo
  CXX      src/cpufeatures.lo
  CC       src/libneon_la-simd_neon.lo
clang: error: unsupported option &#x27;-mfpu=&#x27; for target &#x27;arm64-apple-darwin&#x27;
make: *** [Makefile:651: src/libneon_la-simd_neon.lo] Fehler 1</pre>
