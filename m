From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamlit: 1.58.0 -> 1.60.0
Date: Sun, 26 Jul 2026 02:13:48 +0000
Message-ID: <506038.c5081569864@nixpkgs.nixlore.dev>
In-Reply-To: <506038@nixpkgs.nixlore.dev>
References: <506038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506038#issuecomment-5081569864
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506038`
Commit: `02c577944b59369c4c8a6e668bdf4da654350fbe`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.optuna-dashboard
- python313Packages.sagemaker-mlflow
- python313Packages.txtai
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.txtai

  :white_check_mark: 25 packages built:

- aider-chat-full
- aider-chat-with-browser
- python313Packages.cometx
- python313Packages.extra-streamlit-components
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
### `aarch64-linux`

  :x: 17 packages failed to build:

- aider-chat-with-browser
- mlflow-server
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.optuna-dashboard
- python313Packages.sagemaker-mlflow
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.txtai
- python314Packages.cometx
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.streamlit-kpi-card
- python314Packages.txtai

  :white_check_mark: 20 packages built:

- aider-chat-full
- python313Packages.cometx
- python313Packages.extra-streamlit-components
- python313Packages.skops
- python313Packages.st-pages
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-notify
- python314Packages.extra-streamlit-components
- python314Packages.skops
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-notify
- streamlit

---
### `aarch64-darwin`

  :x: 9 packages failed to build:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

  :white_check_mark: 24 packages built:

- aider-chat-with-browser
- python313Packages.cometx
- python313Packages.extra-streamlit-components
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

Error logs: `aarch64-linux`

aider-chat-with-browser
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest --ignore-glob=tests/scrape/test_scrape.py --ignore-glob=tests/help/test_help.py -k not\ \(test_urls\)\ and\ not\ \(test_get_commit_message_with_custom_prompt\)\ and\ not\ \(test_cmd_read_only_with_image_file\)\ and\ not\ \(test_cmd_tokens_output\)\ and\ not\ \(test_max_context_tokens\)\ and\ not\ \(test_get_commit_message\)\ and\ not\ \(test_browser_flag_imports_streamlit\)\ and\ not\ \(test_simple_send_with_retries\)\ and\ not\ \(test_main_exit_calls_version_check\)\ and\ not\ \(test_simple_send_non_retryable_error\)\ and\ not\ \(test_max_context_tokens\)\ and\ not\ \(test_cmd_tokens_output\)\ and\ not\ \(test_cmd_read_only_with_image_file\)
============================= test session starts ==============================
platform linux -- Python 3.14.6, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pytest.ini
testpaths: tests/basic, tests/help, tests/browser, tests/scrape
plugins: anyio-4.14.2
collecting ...
collecting 7 items
collecting 54 items
collecting 124 items
collecting 165 items
collecting 202 items
collecting 344 items
collecting 427 items                                                           /nix/store/8jdq897j2gpy6nczccsan487yaccnv65-pytest-check-hook/nix-support/setup-hook: line 23:  2742 Aborted                    (core dumped) /nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.streamlit-folium
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/4vkn6p1d5qa9wrc5m1jd9jvb0bdyh4il-python3.13-streamlit-folium-0.27.2-dist
checking for references to /build/ in /nix/store/4vkn6p1d5qa9wrc5m1jd9jvb0bdyh4il-python3.13-streamlit-folium-0.27.2-dist...
patching script interpreter paths in /nix/store/4vkn6p1d5qa9wrc5m1jd9jvb0bdyh4il-python3.13-streamlit-folium-0.27.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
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
Check whether the following modules can be imported: streamlit_folium
qemu-aarch64: ../accel/tcg/cpu-exec.c:908: cpu_loop_exec_tb: Assertion `icount_enabled()&#x27; failed.
/nix/store/8idr60fkalhb9dkwl43fh1p8b5dzzjiw-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   716 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/vw3dn0k4igsk4gvddknhg5c3na3ypbh4-python3-3.13.14/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python313Packages.streamlit-kpi-card
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/984dmgkghxad08zyrfgqfsafa162f7xi-python3.13-streamlit-kpi-card-0.1.2
checking for references to /build/ in /nix/store/984dmgkghxad08zyrfgqfsafa162f7xi-python3.13-streamlit-kpi-card-0.1.2...
patching script interpreter paths in /nix/store/984dmgkghxad08zyrfgqfsafa162f7xi-python3.13-streamlit-kpi-card-0.1.2
stripping (with command strip and flags -S -p) in  /nix/store/984dmgkghxad08zyrfgqfsafa162f7xi-python3.13-streamlit-kpi-card-0.1.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/5wg93qs15x08d82245d9w8ngmhlgjji6-python3.13-streamlit-kpi-card-0.1.2-dist
checking for references to /build/ in /nix/store/5wg93qs15x08d82245d9w8ngmhlgjji6-python3.13-streamlit-kpi-card-0.1.2-dist...
patching script interpreter paths in /nix/store/5wg93qs15x08d82245d9w8ngmhlgjji6-python3.13-streamlit-kpi-card-0.1.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: streamlit_kpi_card
qemu-aarch64: ../accel/tcg/cpu-exec.c:908: cpu_loop_exec_tb: Assertion `icount_enabled()&#x27; failed.
/nix/store/8idr60fkalhb9dkwl43fh1p8b5dzzjiw-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   659 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/vw3dn0k4igsk4gvddknhg5c3na3ypbh4-python3-3.13.14/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.cometx
<pre>checking for references to /build/ in /nix/store/jrap1znvv58iayhaxaqnrsjv535fvxxr-python3.14-cometx-3.6.7...
patching script interpreter paths in /nix/store/jrap1znvv58iayhaxaqnrsjv535fvxxr-python3.14-cometx-3.6.7
stripping (with command strip and flags -S -p) in  /nix/store/jrap1znvv58iayhaxaqnrsjv535fvxxr-python3.14-cometx-3.6.7/lib /nix/store/jrap1znvv58iayhaxaqnrsjv535fvxxr-python3.14-cometx-3.6.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/nl67jx0py56j8rbjrdbs3778i8fnh53h-python3.14-cometx-3.6.7-dist
checking for references to /build/ in /nix/store/nl67jx0py56j8rbjrdbs3778i8fnh53h-python3.14-cometx-3.6.7-dist...
patching script interpreter paths in /nix/store/nl67jx0py56j8rbjrdbs3778i8fnh53h-python3.14-cometx-3.6.7-dist
Rewriting #!/nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/bin/python3.14 to #!/nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6
wrapping `/nix/store/jrap1znvv58iayhaxaqnrsjv535fvxxr-python3.14-cometx-3.6.7/bin/cometx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cometx
qemu-aarch64: ../accel/tcg/cpu-exec.c:908: cpu_loop_exec_tb: Assertion `icount_enabled()&#x27; failed.
/nix/store/92qqkiz4birshinbiq1lnhq8y307pl38-python-imports-check-hook.sh/nix-support/setup-hook: line 6:  1432 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/bin/python3.14 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.streamlit-kpi-card
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/fyavp5hywv1jhrxa5pli2xg2mxqjc7gm-python3.14-streamlit-kpi-card-0.1.2
checking for references to /build/ in /nix/store/fyavp5hywv1jhrxa5pli2xg2mxqjc7gm-python3.14-streamlit-kpi-card-0.1.2...
patching script interpreter paths in /nix/store/fyavp5hywv1jhrxa5pli2xg2mxqjc7gm-python3.14-streamlit-kpi-card-0.1.2
stripping (with command strip and flags -S -p) in  /nix/store/fyavp5hywv1jhrxa5pli2xg2mxqjc7gm-python3.14-streamlit-kpi-card-0.1.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/a8npk292dyfkrq93chccgjmcq8yrgcsv-python3.14-streamlit-kpi-card-0.1.2-dist
checking for references to /build/ in /nix/store/a8npk292dyfkrq93chccgjmcq8yrgcsv-python3.14-streamlit-kpi-card-0.1.2-dist...
patching script interpreter paths in /nix/store/a8npk292dyfkrq93chccgjmcq8yrgcsv-python3.14-streamlit-kpi-card-0.1.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: streamlit_kpi_card
qemu-aarch64: ../accel/tcg/cpu-exec.c:908: cpu_loop_exec_tb: Assertion `icount_enabled()&#x27; failed.
/nix/store/92qqkiz4birshinbiq1lnhq8y307pl38-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   659 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/bin/python3.14 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>
