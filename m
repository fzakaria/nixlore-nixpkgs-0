From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamlit: 1.55.0 -> 1.58.0
Date: Sun, 07 Jun 2026 09:54:52 +0000
Message-ID: <529081.c4642129070@nixpkgs.nixlore.dev>
In-Reply-To: <529081@nixpkgs.nixlore.dev>
References: <529081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529081#issuecomment-4642129070
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529081`
Commit: `880e95f7aa914573f23ad3deb2d7347a629e2533`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.executorch
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 32 packages built:

- aider-chat-full
- aider-chat-with-browser
- mlflow-server
- python313Packages.cometx
- python313Packages.extra-streamlit-components
- python313Packages.mlflow
- python313Packages.optuna-dashboard
- python313Packages.skops
- python313Packages.st-pages
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python313Packages.torchtune
- python313Packages.txtai
- python314Packages.cometx
- python314Packages.extra-streamlit-components
- python314Packages.mlflow
- python314Packages.optuna-dashboard
- python314Packages.skops
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- python314Packages.txtai

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>  File &quot;/build/executorch/extension/llm/tokenizers/test/test_python_bindings.py&quot;, line 94, in test_version
    self.assertEqual(pytorch_tokenizers.__version__, &quot;0.1.0&quot;)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 907, in assertEqual
    assertion_func(first, second, msg=msg)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 1273, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
AssertionError: &#x27;1.3.0&#x27; != &#x27;0.1.0&#x27;
- 1.3.0
+ 0.1.0

=========================== short test summary info ============================
FAILED extension/llm/tokenizers/test/test_python_bindings.py::TestPythonBindings::test_version - AssertionError: &#x27;1.3.0&#x27; != &#x27;0.1.0&#x27;
- 1.3.0
+ 0.1.0
==== 1 failed, 1341 passed, 12 skipped, 29 deselected in 853.90s (0:14:13) =====</pre>

python313Packages.mmengine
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
FAILED tests/test_hooks/test_profiler_hook.py::TestProfilerHook::test_with_runner - AssertionError: No valid profiler activities found
= 1 failed, 786 passed, 124 skipped, 96 deselected, 447 warnings in 288.96s (0:04:48) =</pre>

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
FAILED tests/test_hooks/test_profiler_hook.py::TestProfilerHook::test_with_runner - AssertionError: No valid profiler activities found
= 1 failed, 786 passed, 124 skipped, 96 deselected, 513 warnings in 300.70s (0:05:00) =</pre>
