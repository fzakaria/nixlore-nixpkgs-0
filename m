From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] python3Packages.langgraph*: security fixes
Date: Mon, 09 Mar 2026 19:54:01 +0000
Message-ID: <498090.c4026422236@nixpkgs.nixlore.dev>
In-Reply-To: <498090@nixpkgs.nixlore.dev>
References: <498090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498090#issuecomment-4026422236
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498090`
Commit: `9d7e6eda0a69bdb322832e4eff941802456b1c9a`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 96 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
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
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph-sdk
- python312Packages.langgraph-sdk.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.langgraph.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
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
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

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
tests/test_dist/test_utils.py .s.........sssssssssssssssssssss           [ 20%]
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
tests/test_hooks/test_checkpoint_hook.py ...../nix/store/ps6v8hg09innd1nx4p56mnccfc17j2lw-pytest-check-hook/nix-support/setup-hook: line 23:  9224 Trace/BPT trap: 5          /nix/store/k2yh63ppl7v3g7cisyfwxbfip1nl5jxj-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python312Packages.torchtune
<pre>stripping (with command strip and flags -S) in  /nix/store/y683chqcviy33g1mldjgh9psh1hqwgcy-python3.12-torchtune-0.6.1/lib /nix/store/y683chqcviy33g1mldjgh9psh1hqwgcy-python3.12-torchtune-0.6.1/bin
checking for references to /nix/var/nix/b/4zw6vnz4niyqs4fzy0aisy0nfc/ in /nix/store/763divv3p7c1jsdjhjb51vb60cs7vfca-python3.12-torchtune-0.6.1-dist...
patching script interpreter paths in /nix/store/763divv3p7c1jsdjhjb51vb60cs7vfca-python3.12-torchtune-0.6.1-dist
Rewriting #!/nix/store/k2yh63ppl7v3g7cisyfwxbfip1nl5jxj-python3-3.12.12/bin/python3.12 to #!/nix/store/k2yh63ppl7v3g7cisyfwxbfip1nl5jxj-python3-3.12.12
wrapping `/nix/store/y683chqcviy33g1mldjgh9psh1hqwgcy-python3.12-torchtune-0.6.1/bin/tune&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torchtune
W0309 19:51:51.856000 7407 torch/distributed/elastic/multiprocessing/redirects.py:29] NOTE: Redirects are currently not supported in Windows or MacOs.
/nix/store/1ssapx9c97wy05ghqaza6idjzdg7a6vf-python-imports-check-hook.sh/nix-support/setup-hook: line 6:  7407 Segmentation fault: 11     ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/k2yh63ppl7v3g7cisyfwxbfip1nl5jxj-python3-3.12.12/bin/python3.12 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python313Packages.mmengine
<pre>tests/test_config/test_config.py ......................sss...            [  7%]
tests/test_config/test_lazy.py ...                                       [  8%]
tests/test_data/test_data_utils.py ..                                    [  8%]
tests/test_dataset/test_base_dataset.py ................................ [ 11%]
........                                                                 [ 12%]
tests/test_dataset/test_sampler.py .......                               [ 13%]
tests/test_device/test_device.py .                                       [ 13%]
tests/test_dist/test_dist.py ...........sssssssssssssssssss              [ 17%]
tests/test_dist/test_utils.py .s.........sssssssssssssssssssss           [ 20%]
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
tests/test_hooks/test_checkpoint_hook.py ...../nix/store/fkpl2k9a52x2fj3hjihkg14zq4858r25-pytest-check-hook/nix-support/setup-hook: line 23: 98664 Trace/BPT trap: 5          /nix/store/zbcd1vkil51sfl628pbh2b5z59fibv1r-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
