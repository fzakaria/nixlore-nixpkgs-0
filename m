From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optuna: disable tests that fail on Darwin
Date: Tue, 07 Oct 2025 13:21:32 +0000
Message-ID: <448963.c3376873677@nixpkgs.nixlore.dev>
In-Reply-To: <448963@nixpkgs.nixlore.dev>
References: <448963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448963#issuecomment-3376873677
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448963`
Commit: [`0166906e7c78b7ba1aeb0ccd19acd790427a49af`](https://github.com/NixOS/nixpkgs/commit/0166906e7c78b7ba1aeb0ccd19acd790427a49af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0166906e7c78b7ba1aeb0ccd19acd790427a49af..pull/448963/head))
Merge: [`164941867d721f1708904e463ee3f2ef992bb8d0`](https://github.com/NixOS/nixpkgs/commit/164941867d721f1708904e463ee3f2ef992bb8d0)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/18311873535

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- calibre
- python312Packages.whisperx
- python312Packages.whisperx.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- unbook
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 80 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- exo
- exo.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- supergee
- tts
- tts.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

calibre
<pre>  File &quot;/build/calibre-8.10.0/src/calibre/db/tests/fts_api.py&quot;, line 63, in text_records
    return fts.get_connection().get_dict(&#x27;SELECT * FROM fts_db.books_text&#x27;)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/calibre-8.10.0/src/calibre/db/backend.py&quot;, line 418, in get_dict
    desc = ans.getdescription()
apsw.ExecutionCompleteError: Can&#x27;t get description for statements that have completed execution

======================================================================
FAIL: test_fts_search (calibre.db.tests.fts_api.FTSAPITest.test_fts_search)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/calibre-8.10.0/src/calibre/db/tests/fts_api.py&quot;, line 142, in test_fts_search
    self.assertFalse(fts.all_currently_dirty())
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: [(1, &#x27;TXT&#x27;), (2, &#x27;MD&#x27;)] is not false

----------------------------------------------------------------------
Ran 343 tests in 177.391s

FAILED (failures=1, errors=2, skipped=10)</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- calibre
- python312Packages.whisperx
- python312Packages.whisperx.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- unbook
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 64 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- supergee
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `aarch64-linux`

calibre
<pre>test_fsevents (calibre.test_build.BuildTest.test_fsevents) ... skipped &#x27;FSEvents only present on OS X&#x27; [0.0 s]
test_html2text (calibre.test_build.BuildTest.test_html2text) ... ok [0.0 s]
test_html5_parser (calibre.test_build.BuildTest.test_html5_parser) ... ok [0.0 s]
test_html5lib (calibre.test_build.BuildTest.test_html5lib) ... ok [0.0 s]
test_hunspell (calibre.test_build.BuildTest.test_hunspell) ... ok [0.0 s]
test_imaging (calibre.test_build.BuildTest.test_imaging) ... ok [0.1 s]
test_loaders (calibre.test_build.BuildTest.test_loaders) ... ok [0.0 s]
test_lxml (calibre.test_build.BuildTest.test_lxml) ... ok [0.0 s]
test_lzma (calibre.test_build.BuildTest.test_lzma) ... ok [0.0 s]
test_markdown (calibre.test_build.BuildTest.test_markdown) ... ok [0.0 s]
test_msgpack (calibre.test_build.BuildTest.test_msgpack) ... ok [0.2 s]
test_netifaces (calibre.test_build.BuildTest.test_netifaces) ... ok [0.0 s]
test_openssl (calibre.test_build.BuildTest.test_openssl) ... ok [0.0 s]
test_plugins (calibre.test_build.BuildTest.test_plugins) ... Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;onnxruntime::OnnxRuntimeException&#x27;
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger&amp; onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.

/nix/store/3hinhazfa9ba69id3hz5nliska3c88k5-stdenv-linux/setup: line 1774: 18486 Aborted                    (core dumped) python setup.py test ${EXCLUDED_FLAGS[@]}</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 68 packages failed to build:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- piper-tts
- piper-tts.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

  :white_check_mark: 58 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- pianotrans
- pianotrans.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist

----

- `x86_64-linux` and `aarch64-linux` failures was caused by `calibre`, which should be unrelated.
- `x86_64-darwin` was borken by `sbcl`, which was also [failed on hydra](https://hydra.nixos.org/build/309175361)
-
