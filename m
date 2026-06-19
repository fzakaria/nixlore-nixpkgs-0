From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Fri, 19 Jun 2026 06:26:13 +0000
Message-ID: <532943.c4749045122@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4749045122
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532943`
Commit: `5913f299114846016ee2285bc71f2aa83b13a9ec`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.executorch
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.torchtune
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 9 packages built:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.sagemaker-mlflow
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.sagemaker-mlflow

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 9 packages built:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.sagemaker-mlflow
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.sagemaker-mlflow

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.sagemaker-mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.sagemaker-mlflow

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.torchtune
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 9 packages built:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.sagemaker-mlflow
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.sagemaker-mlflow

---

Error logs: `x86_64-linux`

python313Packages.mmengine
<pre>    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_create_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_config - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_image - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalar - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalars - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_close - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
= 7 failed, 769 passed, 121 skipped, 110 deselected, 447 warnings in 232.59s (0:03:52) =</pre>

python313Packages.torchtune
<pre>
tests/torchtune/training/checkpointing/test_distributed_checkpointer.py::TestDistributedCheckpointer::test_save_load_adapter_checkpoint
  /nix/store/n678a91as05dls78hghfcqygjq7s5h31-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/distributed/checkpoint/state_dict_saver.py:448: UserWarning: Detected an existing checkpoint in /build/pytest-of-nixbld/pytest-0/test_save_load_adapter_checkpo0/epoch_1/adapter_model, overwriting since self.overwrite=True. Past version 2.5 of PyTorch, `overwrite` will default to False. Set this variable to True to maintain this functionality or False to raise when an existing checkpoint is found.
    local_plan = storage_writer.prepare_local_plan(local_plan)

tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
  /build/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.5 in module Dropout(p=0.5, inplace=False). Setting to zero.
    warnings.warn(

tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
  /build/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.3 in module Dropout(p=0.3, inplace=False). Setting to zero.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/torchtune/training/test_metric_logging.py::TestMLFlowLogger::test_log - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/torchtune/training/test_metric_logging.py::TestMLFlowLogger::test_log_dict - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/torchtune/training/test_metric_logging.py::TestMLFlowLogger::test_log_config - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
=== 3 failed, 703 passed, 27 skipped, 107 deselected, 53 warnings in 29.71s ====
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.mmengine
<pre>    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_create_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_config - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_image - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalar - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalars - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_close - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
= 7 failed, 769 passed, 121 skipped, 110 deselected, 447 warnings in 331.43s (0:05:31) =</pre>

---

python313Packages.mmengine
<pre>    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_create_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_config - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_image - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalar - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalars - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_close - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
= 7 failed, 755 passed, 121 skipped, 124 deselected, 447 warnings in 422.21s (0:07:02) =</pre>

python314Packages.mmengine
<pre>    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_create_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_config - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_image - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalar - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalars - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_close - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
= 7 failed, 755 passed, 121 skipped, 124 deselected, 447 warnings in 401.80s (0:06:41) =</pre>

---

Error logs: `aarch64-darwin`

python313Packages.mmengine
<pre>    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /nix/var/nix/builds/nix-77678-2900564783/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /nix/var/nix/builds/nix-77678-2900564783/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_create_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_config - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_image - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalar - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalars - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_close - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
= 7 failed, 713 passed, 73 skipped, 137 deselected, 427 warnings in 134.24s (0:02:14) =</pre>

python313Packages.torchtune
<pre>
tests/torchtune/training/checkpointing/test_distributed_checkpointer.py::TestDistributedCheckpointer::test_save_load_adapter_checkpoint
  /nix/store/dwcfjmdfssdzk17j677nqlq4gj5398gy-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/distributed/checkpoint/state_dict_saver.py:448: UserWarning: Detected an existing checkpoint in /nix/var/nix/builds/nix-77706-3778494573/pytest-of-_nixbld11/pytest-0/test_save_load_adapter_checkpo0/epoch_1/adapter_model, overwriting since self.overwrite=True. Past version 2.5 of PyTorch, `overwrite` will default to False. Set this variable to True to maintain this functionality or False to raise when an existing checkpoint is found.
    local_plan = storage_writer.prepare_local_plan(local_plan)

tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
  /nix/var/nix/builds/nix-77706-3778494573/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.5 in module Dropout(p=0.5, inplace=False). Setting to zero.
    warnings.warn(

tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
  /nix/var/nix/builds/nix-77706-3778494573/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.3 in module Dropout(p=0.3, inplace=False). Setting to zero.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/torchtune/training/test_metric_logging.py::TestMLFlowLogger::test_log - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/torchtune/training/test_metric_logging.py::TestMLFlowLogger::test_log_dict - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/torchtune/training/test_metric_logging.py::TestMLFlowLogger::test_log_config - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
=== 3 failed, 696 passed, 24 skipped, 107 deselected, 73 warnings in 40.97s ====
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.mmengine
<pre>    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /nix/var/nix/builds/nix-77578-3834522891/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /nix/var/nix/builds/nix-77578-3834522891/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_create_experiment - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_config - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_image - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalar - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_add_scalars - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
FAILED tests/test_visualizer/test_vis_backend.py::TestMLflowVisBackend::test_close - mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) is in maintenance mode and will not receive further updates. Please migrate to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to access the latest MLflow features. The `mlflow migrate-filestore` tool migrates your existing data losslessly. See https://mlflow.org/docs/latest/self-hosting/migrate-from-file-store for migration guidance. If the filesystem backend is required for your workflow, set `MLFLOW_ALLOW_FILE_STORE=true` to opt out of this exception.
= 7 failed, 713 passed, 73 skipped, 137 deselected, 427 warnings in 146.81s (0:02:26) =</pre>
