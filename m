From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{streamlit,apache-beam}: relax protobuf
Date: Fri, 20 Mar 2026 21:35:27 +0000
Message-ID: <501672.c4101077514@nixpkgs.nixlore.dev>
In-Reply-To: <501672@nixpkgs.nixlore.dev>
References: <501672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501672#issuecomment-4101077514
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501672`
Commit: `27ad1247998cb7feebde5fe35ec5a3123d2d4145`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist

  :white_check_mark: 58 packages built:

- aider-chat-with-browser
- aider-chat-with-browser.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-avatar.dist
- python313Packages.streamlit-card
- python313Packages.streamlit-card.dist
- python313Packages.streamlit-echarts
- python313Packages.streamlit-echarts.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-kpi-card.dist
- python313Packages.streamlit-notify
- python313Packages.streamlit-notify.dist
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.apache-beam
- python314Packages.apache-beam.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.txtai
- python314Packages.txtai.dist

---

Error logs: `x86_64-linux`

python313Packages.tensorflow-datasets
<pre>FAILED tensorflow_datasets/testing/mocking_test.py::test_mocking_coco_captions[MockPolicy.USE_FILES] - RuntimeError: AttributeError: Failed to construct dataset &quot;coco_captions&quot;, ...
FAILED tensorflow_datasets/core/beam_utils_test.py::test_subsplit_failure_with_batch_size[train[1:]-False] - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/robotics/dataset_importer_builder_test.py::MockRDSDatasetTestRlds::test_tags_are_valid - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/testing/mocking_test.py::test_max_values[MockPolicy.USE_FILES] - RuntimeError: AttributeError: Failed to construct dataset &quot;mnist&quot;, builder_...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_graph - RuntimeError: AttributeError: Failed to construct dataset &quot;ogbg_molpcba&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_graph_with_colors_and_labels - RuntimeError: AttributeError: Failed to construct dataset &quot;ogbg_molpcba&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_missing_sample - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_supervised - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/core/visualization/show_examples_test.py::ShowExamplesTest::test_show_examples_with_batch - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/testing/mocking_test.py::test_mocking_add_tfds_id[MockPolicy.USE_FILES] - RuntimeError: AttributeError: Failed to construct dataset &quot;mnist&quot;, builder_...
FAILED tensorflow_datasets/testing/mocking_test.py::test_mocking_imagenet_decoders[MockPolicy.USE_FILES] - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
SUBFAILED[WN18/reload] tensorflow_datasets/text/wordnet_test.py::WordnetTest::test_info_after_download_and_prepare - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/testing/mocking_test.py::test_cardinality - RuntimeError: AttributeError: Failed to construct dataset &quot;mnist&quot;, builder_...
FAILED tensorflow_datasets/core/dataset_builders/view_builder_test.py::test_view_builder_with_configs_load - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/testing/mocking_test.py::test_mock_data_source - RuntimeError: AttributeError: Failed to construct dataset &quot;imagenet2012&quot;, b...
FAILED tensorflow_datasets/core/dataset_builders/view_builder_test.py::test_beam_view_builder_with_configs_load - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/core/dataset_builders/view_builder_test.py::test_view_builder_without_configs_load - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
FAILED tensorflow_datasets/core/dataset_builders/view_builder_test.py::test_view_builder_tf_dataset_with_configs_load - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
SUBFAILED[WN18RR/reload] tensorflow_datasets/text/wordnet_test.py::WordnetTest::test_info_after_download_and_prepare - AttributeError: &#x27;google._upb._message.FieldDescriptor&#x27; object has no attrib...
========= 77 failed, 3265 passed, 588 skipped, 441 warnings in 59.59s ==========</pre>

python313Packages.unsloth-zoo
<pre>  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/qb0811wxx8x0v4y9i1gwlsyq1qp1vn4y-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/__init__.py&quot;, line 284, in &lt;module&gt;
    from .temporary_patches import (
        encode_conversations_with_harmony,
    )
  File &quot;/nix/store/qb0811wxx8x0v4y9i1gwlsyq1qp1vn4y-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/__init__.py&quot;, line 22, in &lt;module&gt;
    from .gpt_oss import *
  File &quot;/nix/store/qb0811wxx8x0v4y9i1gwlsyq1qp1vn4y-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/gpt_oss.py&quot;, line 1125, in &lt;module&gt;
    device_memory = torch.cuda.memory.mem_get_info(0)[-1]
                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^
  File &quot;/nix/store/0gf9b8xznpzn5r5aml9syxma7519xv7r-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/cuda/memory.py&quot;, line 897, in mem_get_info
    return torch.cuda.cudart().cudaMemGetInfo(device)
           ~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/0gf9b8xznpzn5r5aml9syxma7519xv7r-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 501, in cudart
    _lazy_init()
    ~~~~~~~~~~^^
  File &quot;/nix/store/0gf9b8xznpzn5r5aml9syxma7519xv7r-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 417, in _lazy_init
    raise AssertionError(&quot;Torch not compiled with CUDA enabled&quot;)
AssertionError: Torch not compiled with CUDA enabled</pre>
