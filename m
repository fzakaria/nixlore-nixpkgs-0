From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.authlib: 1.7.2 -> 1.8.0
Date: Tue, 29 Sep 2026 10:54:06 +0000
Message-ID: <568038.c5888754527@nixpkgs.nixlore.dev>
In-Reply-To: <568038@nixpkgs.nixlore.dev>
References: <568038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568038#issuecomment-5888754527
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568038`
Commit: `d407beae5b3c5c62c35e9533321918ad5fb8cc83`

---
### `x86_64-linux`

  ❌ 18 packages failed to build:

- fittrackee
- mistral-vibe
- froide
- powerdns-admin
- pgadmin4-desktopmode
- pgadmin4
- music-assistant
- paperless-ngx
- python313Packages.pysenz
- python313Packages.txtai
- python314Packages.pysenz
- python313Packages.vllm
- python313Packages.kserve
- python314Packages.txtai
- open-webui
- python313Packages.torchrl
- tests.home-assistant-components.senz
- vllm

  ✅ 131 packages built:

- codechecker
- canaille
- kubexhunt
- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- dvc
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- dvc-with-remotes
- mcp-nixos
- inventree
- froide-govplan
- lasuite-drive
- lasuite-meet
- lasuite-docs
- oterm
- mediagoblin
- mealie
- pdf-mcp
- obliteratus
- poetryPlugins.poetry-audit-plugin
- pretalx
- python313Packages.authlib
- pretix
- python313Packages.aiohomeconnect
- python313Packages.confluent-kafka
- python313Packages.celery
- python313Packages.celery-singleton
- python313Packages.celery-redbeat
- python313Packages.django-google-analytics-app
- python313Packages.celery-batches
- python313Packages.django-raster
- python313Packages.django-celery-email
- python313Packages.djmail
- python313Packages.django-celery-beat
- python313Packages.django-lasuite
- python313Packages.dvc-task
- python313Packages.django-celery-results
- python313Packages.django-structlog
- python313Packages.dvc
- python313Packages.django-filingcabinet
- python313Packages.dvc-hdfs
- python313Packages.flower
- python313Packages.dvclive
- python313Packages.kombu
- python313Packages.flask-security
- python313Packages.kanidm
- python313Packages.mistralai
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.nameko
- python313Packages.pydiscovergy
- python313Packages.pylitterbot
- python313Packages.codecarbon
- python313Packages.pyvicare
- python313Packages.safety
- python313Packages.gradio
- python313Packages.pytorch-bench
- python313Packages.smolagents
- python313Packages.swh-journal
- python313Packages.swh-storage
- python313Packages.swh-export
- python313Packages.tenant-schemas-celery
- python313Packages.swh-scheduler
- python313Packages.pytest-celery
- python313Packages.weaviate-client
- python314Packages.aiohomeconnect
- python314Packages.authlib
- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.celery
- python314Packages.confluent-kafka
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.celery-batches
- python314Packages.django-celery-results
- python314Packages.django-google-analytics-app
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.django-filingcabinet
- python314Packages.dvc
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.fastmcp
- python314Packages.flask-security
- python314Packages.flower
- python314Packages.dvc-hdfs
- python314Packages.codecarbon
- python314Packages.kanidm
- python314Packages.kombu
- python314Packages.mistralai
- python314Packages.ha-mcp
- python314Packages.gradio
- python314Packages.nameko
- python314Packages.pydiscovergy
- python313Packages.outlines
- python314Packages.pytest-celery
- python314Packages.pyvicare
- python314Packages.safety
- python314Packages.pylitterbot
- python314Packages.pytorch-bench
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.mmcv
- python314Packages.tenant-schemas-celery
- python314Packages.mmengine
- python314Packages.swh-journal
- python314Packages.weaviate-client
- python314Packages.swh-export
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- safety-cli
- shelfmark
- romm
- python314Packages.smolagents
- rembg
- tests.home-assistant-components.vicare
- swh
- tests.home-assistant-components.discovergy
- tests.home-assistant-components.home_connect
- tests.home-assistant-components.litterrobot
- weblate

---

Error logs: `x86_64-linux`

fittrackee
<pre>fittrackee/tests/oauth2/test_oauth2_routes.py::TestOAuthIssueRefreshToken::test_it_returns_new_token_when_grant_is_refresh_token_and_user_is_suspended
fittrackee/tests/oauth2/test_oauth2_routes.py::TestOAuthIssueRefreshToken::test_it_revokes_old_token
  /build/source/fittrackee/oauth2/grants.py:71: LegacyAPIWarning: The Query.get() method is considered legacy as of the 1.x series of SQLAlchemy and becomes a legacy construct in 2.0. The method is now available as Session.get() (deprecated since: 2.0) (Background on SQLAlchemy 2.0 at: https://sqlalche.me/e/b8d9)
    return User.query.get(credential.user_id)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED fittrackee/tests/users/test_users_utils.py::TestDecodeUserToken::test_it_raises_error_when_token_body_is_invalid - jwt.exceptions.DecodeError: Invalid payload padding
========== 1 failed, 3820 passed, 120 warnings in 3927.17s (1:05:27) ===========
stopping postgresql
waiting for server to shut down....2026-09-28 23:52:29.382 UTC [1805] LOG:  received fast shutdown request
2026-09-28 23:52:29.387 UTC [1805] LOG:  aborting any active transactions
2026-09-28 23:52:29.393 UTC [1805] LOG:  background worker &quot;logical replication launcher&quot; (PID 1814) exited with exit code 1
.2026-09-28 23:52:30.902 UTC [1809] LOG:  checkpoint complete: wrote 2950 buffers (18.0%), wrote 2 SLRU buffers; 0 WAL file(s) added, 2 removed, 18 recycled; write=111.253 s, sync=0.217 s, total=112.736 s; sync files=11118, longest=0.006 s, average=0.001 s; distance=329191 kB, estimate=413756 kB; lsn=1/46389458, redo lsn=1/433383B8
2026-09-28 23:52:30.903 UTC [1809] LOG:  shutting down
2026-09-28 23:52:30.904 UTC [1809] LOG:  checkpoint starting: shutdown immediate
2026-09-28 23:52:31.141 UTC [1809] LOG:  checkpoint complete: wrote 425 buffers (2.6%), wrote 1 SLRU buffers; 0 WAL file(s) added, 3 removed, 0 recycled; write=0.006 s, sync=0.035 s, total=0.238 s; sync files=42, longest=0.002 s, average=0.001 s; distance=49476 kB, estimate=377328 kB; lsn=1/463894D0, redo lsn=1/463894D0
2026-09-28 23:52:31.206 UTC [1805] LOG:  database system is shut down
 done
server stopped</pre>

mistral-vibe
<pre>6.86s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
6.53s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
6.50s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
6.21s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
6.10s call     tests/cli/textual_ui/test_queue_selection_ui.py::test_edit_mode_hint_persists_until_exit
=========================== short test summary info ============================
FAILED tests/cli/test_ui_clipboard_notifications.py::test_action_copy_selection_shows_clipboard_notice[True] - textual.worker.WorkerFailed: Worker raised exception: NoMatches(&quot;No nodes match &#x27;#chat&#x27; on WordSelectScreen(id=&#x27;_default&#x27;)&quot;)
FAILED tests/cli/textual_ui/test_chat_input_word_drag.py::test_pause_after_double_click_resets_to_char - AssertionError: assert 1 == 2
 +  where 1 = ChatTextArea(id=&#x27;input&#x27;)._click_chain
FAILED tests/cli/textual_ui/test_chat_input_word_drag.py::test_jitter_within_word_does_not_break_click_chain - AssertionError: assert 1 == 3
 +  where 1 = ChatTextArea(id=&#x27;input&#x27;)._click_chain
FAILED tests/cli/textual_ui/test_chat_input_word_drag.py::test_click_chain_loops_after_triple_click - AssertionError: assert 1 == 3
 +  where 1 = ChatTextArea(id=&#x27;input&#x27;)._click_chain
FAILED tests/core/config/test_fingerprint.py::TestCreateFileFingerprint::test_changes_when_file_changes - AssertionError: assert &#x27;34:189385308:1790634198243517027:7&#x27; != &#x27;34:189385308:1790634198243517027:7&#x27;
 +  where &#x27;34:189385308:1790634198243517027:7&#x27; = create_file_fingerprint(&lt;_io.BufferedReader name=&#x27;/build/pytest-of-nixbld/pytest-0/popen-gw8/test_cwd575/config.toml&#x27;&gt;)
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
==== 9 failed, 10476 passed, 239 skipped, 74 warnings in 151.32s (0:02:31) =====</pre>

froide
<pre>ERROR froide/foirequest/tests/test_request.py::test_approve_message - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_approve_attachment - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_throttling_same_as - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_resolution - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_project.py::RequestProjectTest::test_create_project_full_text - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_logged_in_request_no_public_body - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_mail.py::test_deferred - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_public_body_new_user_request - django.db.utils.OperationalError: out of shared memory
=========== 34 passed, 65 warnings, 297 errors in 363.93s (0:06:03) ============
stopping postgresql
waiting for server to shut down....2026-09-28 22:52:46.869 UTC [4678] LOG:  received fast shutdown request
2026-09-28 22:52:46.876 UTC [4678] LOG:  aborting any active transactions
2026-09-28 22:52:46.879 UTC [4678] LOG:  background worker &quot;logical replication launcher&quot; (PID 4687) exited with exit code 1
.....2026-09-28 22:52:52.493 UTC [4682] LOG:  checkpoint complete: wrote 5491 buffers (33.5%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 29 recycled; write=71.557 s, sync=4.888 s, total=76.643 s; sync files=19888, longest=0.084 s, average=0.001 s; distance=474385 kB, estimate=474385 kB; lsn=0/1E6AA448, redo lsn=0/1E6AA3B8
2026-09-28 22:52:52.495 UTC [4682] LOG:  shutting down
2026-09-28 22:52:52.498 UTC [4682] LOG:  checkpoint starting: shutdown immediate
2026-09-28 22:52:52.510 UTC [4682] LOG:  checkpoint complete: wrote 0 buffers (0.0%), wrote 0 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.016 s; sync files=0, longest=0.000 s, average=0.000 s; distance=0 kB, estimate=426947 kB; lsn=0/1E6AA4C0, redo lsn=0/1E6AA4C0
2026-09-28 22:52:52.580 UTC [4678] LOG:  database system is shut down
 done
server stopped</pre>

pgadmin4-desktopmode
<pre>    from .connection import Connection
  File &quot;/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/connection.py&quot;, line 35, in &lt;module&gt;
    from .cursor import DictCursor, AsyncDictCursor, AsyncDictServerCursor
  File &quot;/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/cursor.py&quot;, line 25, in &lt;module&gt;
    configure_driver_encodings(encodings)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File &quot;/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/encoding.py&quot;, line 64, in configure_driver_encodings
    psycopg._encodings._py_codecs[key] = python_encoding
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
TypeError: &#x27;tuple&#x27; object does not support item assignment
stopping postgresql
waiting for server to shut down....2026-09-28 22:26:40.171 UTC [12295] LOG:  received fast shutdown request
2026-09-28 22:26:40.175 UTC [12295] LOG:  aborting any active transactions
2026-09-28 22:26:40.177 UTC [12295] LOG:  background worker &quot;logical replication launcher&quot; (PID 12304) exited with exit code 1
2026-09-28 22:26:40.180 UTC [12299] LOG:  shutting down
2026-09-28 22:26:40.181 UTC [12299] LOG:  checkpoint starting: shutdown immediate
2026-09-28 22:26:40.412 UTC [12299] LOG:  checkpoint complete: wrote 952 buffers (5.8%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.029 s, sync=0.199 s, total=0.233 s; sync files=310, longest=0.006 s, average=0.001 s; distance=4374 kB, estimate=4374 kB; lsn=0/1BAB7D0, redo lsn=0/1BAB7D0
2026-09-28 22:26:40.432 UTC [12295] LOG:  database system is shut down
 done
server stopped</pre>

pgadmin4
<pre>    from .connection import Connection
  File &quot;/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/connection.py&quot;, line 35, in &lt;module&gt;
    from .cursor import DictCursor, AsyncDictCursor, AsyncDictServerCursor
  File &quot;/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/cursor.py&quot;, line 25, in &lt;module&gt;
    configure_driver_encodings(encodings)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File &quot;/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/encoding.py&quot;, line 64, in configure_driver_encodings
    psycopg._encodings._py_codecs[key] = python_encoding
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
TypeError: &#x27;tuple&#x27; object does not support item assignment
stopping postgresql
waiting for server to shut down....2026-09-28 22:26:32.323 UTC [12066] LOG:  received fast shutdown request
2026-09-28 22:26:32.330 UTC [12066] LOG:  aborting any active transactions
2026-09-28 22:26:32.335 UTC [12066] LOG:  background worker &quot;logical replication launcher&quot; (PID 12075) exited with exit code 1
2026-09-28 22:26:32.335 UTC [12070] LOG:  shutting down
2026-09-28 22:26:32.336 UTC [12070] LOG:  checkpoint starting: shutdown immediate
2026-09-28 22:26:32.570 UTC [12070] LOG:  checkpoint complete: wrote 952 buffers (5.8%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.018 s, sync=0.213 s, total=0.236 s; sync files=310, longest=0.003 s, average=0.001 s; distance=4374 kB, estimate=4374 kB; lsn=0/1BAB7D0, redo lsn=0/1BAB7D0
2026-09-28 22:26:32.603 UTC [12066] LOG:  database system is shut down
 done
server stopped</pre>

python313Packages.pysenz
<pre>adding &#x27;pysenz/__init__.py&#x27;
adding &#x27;pysenz/account.py&#x27;
adding &#x27;pysenz/api.py&#x27;
adding &#x27;pysenz/auth.py&#x27;
adding &#x27;pysenz/py.typed&#x27;
adding &#x27;pysenz/thermostat.py&#x27;
adding &#x27;pysenz/typing.py&#x27;
adding &#x27;pysenz-1.1.2.dist-info/licenses/COPYING&#x27;
adding &#x27;pysenz-1.1.2.dist-info/METADATA&#x27;
adding &#x27;pysenz-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;pysenz-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;pysenz-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pysenz-1.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pysenz-1.1.2-py3-none-any.whl
  - authlib&lt;1.8.0 not satisfied by version 1.8.0</pre>
