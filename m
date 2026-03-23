From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.samplerate: 0.2.3 -> 0.2.4
Date: Mon, 23 Mar 2026 01:26:48 +0000
Message-ID: <502347.c4107445722@nixpkgs.nixlore.dev>
In-Reply-To: <502347@nixpkgs.nixlore.dev>
References: <502347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502347#issuecomment-4107445722
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502347`
Commit: `8b822ed1bdff1b635f35b3b7d2b8c64c30b8a36c`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- tts
- tts.dist

  :white_check_mark: 56 packages built:

- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- calibre
- convertx
- exo
- exo.dist
- frigate
- ledfx
- ledfx.dist
- music-assistant
- music-assistant.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.samplerate
- python313Packages.samplerate.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python314Packages.librosa
- python314Packages.librosa.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.piano-transcription-inference
- python314Packages.piano-transcription-inference.dist
- python314Packages.samplerate
- python314Packages.samplerate.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- python314Packages.torchlibrosa
- python314Packages.torchlibrosa.dist
- redlist
- redlist.dist
- supergee
- unbook
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python313Packages.tensorflow-datasets
<pre>FAILED tensorflow_datasets/testing/mocking_test.py::test_custom_as_dataset[MockPolicy.USE_FILES] - RuntimeError: AttributeError: Failed to construct dataset &quot;librispeech_lm&quot;,...
SUBFAILED[WN18/reload] tensorflow_datasets/text/wordnet_test.py::WordnetTest::test_info_after_download_and_prepare - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/testing/mocking_test.py::test_mock_data_source - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/testing/mocking_test.py::test_max_values[MockPolicy.USE_FILES] - RuntimeError: AttributeError: Failed to construct dataset &quot;mnist&quot;, builder_...
FAILED tensorflow_datasets/testing/mocking_test.py::test_mock_multiple_data_source - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/testing/mocking_test.py::test_as_data_source_fn - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/testing/mocking_test.py::test_mock_data_auto - RuntimeError: AttributeError: Failed to construct dataset &quot;mnist&quot;, builder_...
SUBFAILED[WN18RR/reload] tensorflow_datasets/text/wordnet_test.py::WordnetTest::test_info_after_download_and_prepare - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/testing/mocking_test.py::test_mocked_data_source_is_pickable - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_graph - RuntimeError: AttributeError: Failed to construct dataset &quot;ogbg_molpcba&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_graph_with_colors_and_labels - RuntimeError: AttributeError: Failed to construct dataset &quot;ogbg_molpcba&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_missing_sample - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_supervised - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_with_batch - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/core/dataset_builders/view_builder_test.py::test_view_builder_with_configs_load - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/core/dataset_builders/view_builder_test.py::test_beam_view_builder_with_configs_load - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/core/dataset_builders/view_builder_test.py::test_view_builder_without_configs_load - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/core/dataset_builders/view_builder_test.py::test_view_builder_tf_dataset_with_configs_load - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
==== 77 failed, 3265 passed, 588 skipped, 432 warnings in 95.23s (0:01:35) =====</pre>
