From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamlit: 1.61.0 -> 1.61.1
Date: Tue, 11 Aug 2026 04:46:07 +0000
Message-ID: <551288.c5249089251@nixpkgs.nixlore.dev>
In-Reply-To: <551288@nixpkgs.nixlore.dev>
References: <551288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551288#issuecomment-5249089251
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551288`
Commit: `579aef6c2597a5ce84fd28c4662fa65e643458f6`

---
### `x86_64-linux`

  :white_check_mark: 37 packages built:

- aider-chat-full
- aider-chat-with-browser
- mlflow-server
- python313Packages.cometx
- python313Packages.extra-streamlit-components
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.optuna-dashboard
- python313Packages.sagemaker-mlflow
- python313Packages.skops
- python313Packages.st-pages
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python313Packages.txtai
- python314Packages.cometx
- python314Packages.extra-streamlit-components
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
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
- streamlit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.txtai

  :white_check_mark: 36 packages built:

- aider-chat-full
- aider-chat-with-browser
- mlflow-server
- python313Packages.cometx
- python313Packages.extra-streamlit-components
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.optuna-dashboard
- python313Packages.sagemaker-mlflow
- python313Packages.skops
- python313Packages.st-pages
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python314Packages.cometx
- python314Packages.extra-streamlit-components
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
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
- streamlit

---
### `aarch64-darwin`

  :white_check_mark: 34 packages built:

- aider-chat-full
- aider-chat-with-browser
- mlflow-server
- python313Packages.cometx
- python313Packages.extra-streamlit-components
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.skops
- python313Packages.st-pages
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python314Packages.cometx
- python314Packages.extra-streamlit-components
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.skops
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- streamlit

---

python313Packages.txtai
<pre>checking for references to /build/ in /nix/store/39g231g29dgwp46qd12438brf88xwqin-python3.13-txtai-9.10.0-dist...
patching script interpreter paths in /nix/store/39g231g29dgwp46qd12438brf88xwqin-python3.13-txtai-9.10.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 1 minutes 29 seconds
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: txtai
qemu-aarch64: ../accel/tcg/cpu-exec.c:908: cpu_loop_exec_tb: Assertion `icount_enabled()&#x27; failed.
/nix/store/02y1688pfslcvbx14zq1c4ggkmb4a0kb-python-imports-check-hook.sh/nix-support/setup-hook: line 6:  3781 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/aihp1b5bb49f4xwy1pzy4ms435ansvvs-python3-3.13.14/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>
