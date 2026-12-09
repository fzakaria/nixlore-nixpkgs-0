From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-firestore: 2.34.1 -> 2.34.2
Date: Wed, 09 Dec 2026 20:04:25 +0000
Message-ID: <599572.c7564121133@nixpkgs.nixlore.dev>
In-Reply-To: <599572@nixpkgs.nixlore.dev>
References: <599572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599572#issuecomment-7564121133
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599572 --checkout commit`
Commit: `b979ddc1285a87008b06f465503e29886296545e`

---
### `aarch64-darwin`

  ❌ 35 packages failed to build:

- aider-chat-with-bedrock
- aider-chat-with-help
- aider-chat-with-browser
- mediagoblin
- froide-govplan
- humanbound
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-google-analytics-app
- python313Packages.django-raster
- python313Packages.djmail
- python313Packages.django-filingcabinet
- python313Packages.django-structlog
- python313Packages.dvc-task
- python313Packages.dvc
- python313Packages.dvclive
- python313Packages.dvc-hdfs
- python313Packages.jupysql-plugin
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.ploomber-core
- python313Packages.posthog
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python313Packages.jupysql
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python313Packages.mmcv
- python314Packages.mmengine
- python314Packages.mmcv
- python313Packages.mmengine
- vectorcode
- vimPlugins.vectorcode-nvim

  ✅ 39 packages built:

- aider-chat
- aider-chat-with-playwright
- dvc
- dvc-with-remotes
- aider-chat-full
- python313Packages.aioaquarite
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.flower
- python313Packages.google-cloud-firestore
- python313Packages.firebase-admin
- paperless-ngx
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.aioaquarite
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-raster
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.django-structlog
- python314Packages.dvc-task
- python314Packages.flower
- python314Packages.google-cloud-firestore
- python314Packages.firebase-admin
- python314Packages.jupysql-plugin
- python314Packages.jupysql
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
- tftui

---

aider-chat-with-help
<pre>collecting ...
collecting 54 items
collecting 428 items
collected 476 items / 18 deselected / 458 selected

tests/basic/test_analytics.py .......                                    [  1%]
tests/basic/test_aws_credentials.py .....                                [  2%]
tests/basic/test_coder.py ..........................................     [ 11%]
tests/basic/test_commands.py ........................................... [ 21%]
.........................                                                [ 26%]
tests/basic/test_deprecated.py ...                                       [ 27%]
tests/basic/test_editblock.py .........................                  [ 32%]
tests/basic/test_editor.py .....                                         [ 33%]
tests/basic/test_exceptions.py ......                                    [ 35%]
tests/basic/test_find_or_blocks.py .                                     [ 35%]
tests/basic/test_history.py ......                                       [ 36%]
tests/basic/test_io.py ........................                          [ 41%]
tests/basic/test_linter.py ...s...                                       [ 43%]
tests/basic/test_main.py ............................................... [ 53%]
..............</pre>

aider-chat-with-browser
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest --ignore-glob=tests/scrape/test_scrape.py --ignore-glob=tests/help/test_help.py -k not\ \(test_urls\)\ and\ not\ \(test_get_commit_message_with_custom_prompt\)\ and\ not\ \(test_cmd_read_only_with_image_file\)\ and\ not\ \(test_cmd_tokens_output\)\ and\ not\ \(test_max_context_tokens\)\ and\ not\ \(test_get_commit_message\)\ and\ not\ \(test_browser_flag_imports_streamlit\)\ and\ not\ \(test_simple_send_with_retries\)\ and\ not\ \(test_main_exit_calls_version_check\)\ and\ not\ \(test_simple_send_non_retryable_error\)\ and\ not\ \(test_dark_mode_sets_code_theme\)\ and\ not\ \(test_default_env_file_sets_automatic_variable\)\ and\ not\ \(test_pipe_editor\)
============================= test session starts ==============================
platform darwin -- Python 3.14.10, pytest-9.1.1, pluggy-1.7.0
rootdir: /nix/var/nix/builds/nix-66358-894773934/source
configfile: pytest.ini
testpaths: tests/basic, tests/help, tests/browser, tests/scrape
plugins: anyio-4.15.1
collecting ...
collecting 54 items                                                            </pre>
