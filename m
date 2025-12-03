From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain: disable flaky, load-sensitive tests
Date: Wed, 03 Dec 2025 18:31:11 +0000
Message-ID: <466406.c3608247874@nixpkgs.nixlore.dev>
In-Reply-To: <466406@nixpkgs.nixlore.dev>
References: <466406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466406#issuecomment-3608247874
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466406`
Commit: `0f46641f4f3d628987fba7c629f146c9c6592e54`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

  :white_check_mark: 60 packages built:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist

---

Error logs: `aarch64-darwin`

python312Packages.mmengine
<pre>tests/test_config/test_config.py ......................sss...            [  7%]
tests/test_config/test_lazy.py ...                                       [  8%]
tests/test_data/test_data_utils.py ..                                    [  8%]
tests/test_dataset/test_base_dataset.py ................................ [ 11%]
........                                                                 [ 12%]
tests/test_dataset/test_sampler.py .......                               [ 13%]
tests/test_device/test_device.py .                                       [ 13%]
tests/test_dist/test_dist.py ...........sssssssssssssssssss              [ 17%]
tests/test_dist/test_utils.py .s.........ssssssFFFFsssssssssss           [ 20%]
tests/test_evaluator/test_evaluator.py ....s....                         [ 21%]
tests/test_evaluator/test_metric.py ...                                  [ 21%]
tests/test_fileio/test_backends/test_backend_utils.py .                  [ 22%]
tests/test_fileio/test_backends/test_base_storage_backend.py .           [ 22%]
tests/test_fileio/test_backends/test_lmdb_backend.py ...                 [ 22%]
tests/test_fileio/test_backends/test_local_backend.py .................. [ 24%]
.......                                                                  [ 25%]
tests/test_fileio/test_backends/test_memcached_backend.py ...            [ 25%]
tests/test_fileio/test_fileio.py .......                                 [ 26%]
tests/test_fileio/test_io.py ..............                              [ 27%]
tests/test_hooks/test_checkpoint_hook.py ...../nix/store/09c9sskp507h4kd6id9gn0yijs5y3mhd-pytest-check-hook/nix-support/setup-hook: line 23: 23353 Trace/BPT trap: 5          /nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.mmengine
<pre>tests/test_config/test_config.py ......................sss...            [  7%]
tests/test_config/test_lazy.py ...                                       [  8%]
tests/test_data/test_data_utils.py ..                                    [  8%]
tests/test_dataset/test_base_dataset.py ................................ [ 11%]
........                                                                 [ 12%]
tests/test_dataset/test_sampler.py .......                               [ 13%]
tests/test_device/test_device.py .                                       [ 13%]
tests/test_dist/test_dist.py ...........FFFFFFFFFFsssssssss              [ 17%]
tests/test_dist/test_utils.py .s.........FFFFFssssssssssssssss           [ 20%]
tests/test_evaluator/test_evaluator.py ....s....                         [ 21%]
tests/test_evaluator/test_metric.py ...                                  [ 21%]
tests/test_fileio/test_backends/test_backend_utils.py .                  [ 22%]
tests/test_fileio/test_backends/test_base_storage_backend.py .           [ 22%]
tests/test_fileio/test_backends/test_lmdb_backend.py ...                 [ 22%]
tests/test_fileio/test_backends/test_local_backend.py .................. [ 24%]
.......                                                                  [ 25%]
tests/test_fileio/test_backends/test_memcached_backend.py ...            [ 25%]
tests/test_fileio/test_fileio.py .......                                 [ 26%]
tests/test_fileio/test_io.py ..............                              [ 27%]
tests/test_hooks/test_checkpoint_hook.py ...../nix/store/f6pxvw5v5s6w9f59f5vz44yr6il407g3-pytest-check-hook/nix-support/setup-hook: line 23: 23800 Trace/BPT trap: 5          /nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
