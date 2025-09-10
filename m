From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langchain-tests: 0.3.20 -> 0.3.21
Date: Wed, 10 Sep 2025 19:09:46 +0000
Message-ID: <441595.c3276196769@nixpkgs.nixlore.dev>
In-Reply-To: <441595@nixpkgs.nixlore.dev>
References: <441595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441595#issuecomment-3276196769
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441595`
Commit: `092896e14297ade94d6def650e7d720b3f102e38`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

  :white_check_mark: 78 packages built:

- mlflow-server
- mlflow-server.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

---

Error logs: `aarch64-darwin`

python312Packages.mmengine
<pre>tests/test_strategies/test_fsdp.py sss                                   [ 85%]
tests/test_structures/test_data_element.py ..s................           [ 87%]
tests/test_structures/test_instance_data.py ....                         [ 87%]
tests/test_structures/test_label_data.py s..                             [ 88%]
tests/test_structures/test_pixel_data.py ...                             [ 88%]
tests/test_testing/test_compare.py ...........                           [ 89%]
tests/test_testing/test_runner_test_case.py .....                        [ 90%]
tests/test_utils/test_dl_utils/test_get_env.py .                         [ 90%]
tests/test_utils/test_dl_utils/test_setup_env.py F                       [ 90%]
tests/test_utils/test_dl_utils/test_time_counter.py ..                   [ 90%]
tests/test_utils/test_dl_utils/test_torch_ops.py .                       [ 90%]
tests/test_utils/test_dl_utils/test_trace.py .                           [ 90%]
tests/test_utils/test_manager.py ...                                     [ 91%]
tests/test_utils/test_package_utils.py ..                                [ 91%]
tests/test_utils/test_progressbar.py .ss...                              [ 92%]
tests/test_utils/test_progressbar_rich.py ...                            [ 92%]
tests/test_utils/test_timer.py sss                                       [ 92%]
tests/test_visualizer/test_vis_backend.py .............................. [ 96%]
......sssssss                                                            [ 97%]
tests/test_visualizer/test_visualizer.py .........../nix/store/n37pazvby213lpwmnfc77fwmxlwy7i37-pytest-check-hook/nix-support/setup-hook: line 23: 95462 Trace/BPT trap: 5          /nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.mmengine
<pre>tests/test_strategies/test_fsdp.py sss                                   [ 85%]
tests/test_structures/test_data_element.py ..s................           [ 87%]
tests/test_structures/test_instance_data.py ....                         [ 87%]
tests/test_structures/test_label_data.py s..                             [ 88%]
tests/test_structures/test_pixel_data.py ...                             [ 88%]
tests/test_testing/test_compare.py ...........                           [ 89%]
tests/test_testing/test_runner_test_case.py .....                        [ 90%]
tests/test_utils/test_dl_utils/test_get_env.py .                         [ 90%]
tests/test_utils/test_dl_utils/test_setup_env.py F                       [ 90%]
tests/test_utils/test_dl_utils/test_time_counter.py ..                   [ 90%]
tests/test_utils/test_dl_utils/test_torch_ops.py .                       [ 90%]
tests/test_utils/test_dl_utils/test_trace.py .                           [ 90%]
tests/test_utils/test_manager.py ...                                     [ 91%]
tests/test_utils/test_package_utils.py ..                                [ 91%]
tests/test_utils/test_progressbar.py .ss...                              [ 92%]
tests/test_utils/test_progressbar_rich.py ...                            [ 92%]
tests/test_utils/test_timer.py sss                                       [ 92%]
tests/test_visualizer/test_vis_backend.py .............................. [ 96%]
......sssssss                                                            [ 97%]
tests/test_visualizer/test_visualizer.py .........../nix/store/fsxlyz34q3h6q2i8kf3bjq5h66mpip20-pytest-check-hook/nix-support/setup-hook: line 23:  4476 Trace/BPT trap: 5          /nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/bin/python3.13 "${flagsArray[@]}"</pre>

### Related PRs

#441544 to fix `mmengine` tests.
