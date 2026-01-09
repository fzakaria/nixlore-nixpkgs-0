From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-metadata: 1.17.2 -> 1.17.3
Date: Fri, 09 Jan 2026 00:03:27 +0000
Message-ID: <478232.c3726439640@nixpkgs.nixlore.dev>
In-Reply-To: <478232@nixpkgs.nixlore.dev>
References: <478232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478232#issuecomment-3726439640
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478232`
Commit: `f97d453986776084eaab620d209fef0f48d64fa4`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist

  :white_check_mark: 4 packages built:

- python313Packages.tensorflow-metadata
- python313Packages.tensorflow-metadata.dist
- python314Packages.tensorflow-metadata
- python314Packages.tensorflow-metadata.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.tensorflow-metadata
- python313Packages.tensorflow-metadata.dist
- python314Packages.tensorflow-metadata
- python314Packages.tensorflow-metadata.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.tensorflow-metadata
- python313Packages.tensorflow-metadata.dist
- python314Packages.tensorflow-metadata
- python314Packages.tensorflow-metadata.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.tensorflow-metadata
- python313Packages.tensorflow-metadata.dist
- python314Packages.tensorflow-metadata
- python314Packages.tensorflow-metadata.dist

---

Error logs: `x86_64-linux`

python313Packages.tensorflow-datasets
<pre>ERROR tensorflow_datasets/datasets/salient_span_wikipedia/salient_span_wikipedia_dataset_builder_test.py::SalientSpanWikipediaDocumentsTest::test_session - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/dataset_importer_builder_test.py::MockRDSDatasetTestRlds::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestSd::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_few/rlu_dmlab_explore_object_rewards_few_test.py::RluDmlabExploreObjectRewardsFewTest::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/structured/web_graph/web_graph_test.py::WebGraphTest::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/read_only_builder_test.py::test_builder_from_files_multi_dir[DummyNoConfMnist] - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_control_suite/rlu_control_suite_test.py::RluControlSuiteTest::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_locomotion/rlu_locomotion_test.py::RluLocomotionTest::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/beam_utils_test.py::test_subsplit_failure_with_batch_size[train[1:]-False] - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/splits_test.py::SplitsTest::test_sub_split_num_shards - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/read_only_builder_test.py::test_builder_from_directories_reading[DummyNoConfMnist] - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_rwrl/rlu_rwrl_test.py::RluRwrlTest::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_seekavoid_arena01/rlu_dmlab_seekavoid_arena01_test.py::RluDmlabSeekavoidArena01Test::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_rooms_select_nonmatching_object/rlu_dmlab_rooms_select_nonmatching_object_test.py::RluDmlabRoomsSelectNonmatchingObjectTest::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/datasets/salient_span_wikipedia/salient_span_wikipedia_dataset_builder_test.py::SalientSpanWikipediaDocumentsTest::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/read_only_builder_test.py::test_builder_files_exists[DummyConfigMnist] - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/splits_test.py::SplitsTest::test_sub_split_shard_lengths - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/decode/partial_decode_test.py::test_partial_decode - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
=== 35 failed, 3195 passed, 570 skipped, 674 warnings, 128 errors in 55.11s ====</pre>
