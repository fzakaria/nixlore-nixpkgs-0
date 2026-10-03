From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvector: 0.8.6 -> 0.8.7
Date: Sat, 03 Oct 2026 11:10:15 +0000
Message-ID: <569317.c5968591891@nixpkgs.nixlore.dev>
In-Reply-To: <569317@nixpkgs.nixlore.dev>
References: <569317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569317#issuecomment-5968591891
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569317`
Commit: `972df9c99e72b306584a7055fa20d21a4130692d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 69 packages built:

- discourse
- discourseAllPlugins
- langgraph-cli
- mlflow-server
- open-webui
- postgresql14Packages.pgvector
- postgresql15Packages.pgvector
- postgresql16Packages.pgvector
- postgresql17Packages.pgvector
- postgresqlPackages.pgvector (postgresql18Packages.pgvector)
- postgresql19Packages.pgvector
- python313Packages.daft
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nemo-relay
- python313Packages.pgvector
- python313Packages.sagemaker-mlflow
- python313Packages.txtai
- python314Packages.daft
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.nemo-relay
- python314Packages.pgvector
- python314Packages.sagemaker-mlflow
- python314Packages.txtai

---

python314Packages.mmengine
<pre>tests/test_visualizer/test_visualizer.py::TestVisualizer::test_chain_call
  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_utils/test_timer.py::test_timer_context - AssertionError: assert 0.040000000000000036 &lt; 0.03
= 1 failed, 767 passed, 121 skipped, 118 deselected, 443 warnings in 937.79s (0:15:37) =</pre>
