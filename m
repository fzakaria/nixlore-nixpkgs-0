From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.playwright: update hash, playwright-webkit: add missing libmanette
Date: Wed, 16 Sep 2026 11:04:13 +0000
Message-ID: <563824.c5696425807@nixpkgs.nixlore.dev>
In-Reply-To: <563824@nixpkgs.nixlore.dev>
References: <563824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563824#issuecomment-5696425807
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563824`
Commit: `67bf9043b15f21bb8d3379c58c47741b05db922f`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- weblate
- python313Packages.torchrl

  ✅ 106 packages built:

- d2
- lacus
- froide-govplan
- froide
- aider-chat-with-playwright
- lasuite-drive
- changedetection-io
- lasuite-meet
- lasuite-docs
- inventree
- authentik
- netbox (netbox_4_6)
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-routing
- adscan
- netboxPlugins.netbox-plugin-prometheus-sd
- playwright-mcp
- playwright-test
- pinnwand
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-contract
- openhack
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-floorplan-plugin
- python313Packages.django-polymorphic
- peering-manager
- python313Packages.django-filer
- python313Packages.django-rest-polymorphic
- python313Packages.batchspawner
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwrightcapture
- python313Packages.pycookiecheat
- python313Packages.pytest-playwright
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.dockerspawner
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.oauthenticator
- python313Packages.tf-playwright-stealth
- python313Packages.lacuscore
- python313Packages.strawberry-graphql-django
- pretalx
- python313Packages.shiny
- python313Packages.great-tables
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python313Packages.viser
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.django-filer
- python314Packages.django-filingcabinet
- python314Packages.great-tables
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.dockerspawner
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.jupyterhub
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.lacuscore
- python314Packages.pytest-playwright
- python314Packages.pycookiecheat
- python314Packages.playwrightcapture
- python314Packages.batchspawner
- python314Packages.oauthenticator
- python314Packages.shiny
- python313Packages.streamlit-folium
- python314Packages.tf-playwright-stealth
- python314Packages.strawberry-graphql-django
- pytr
- subcat
- python313Packages.reflex
- python314Packages.reflex
- shot-scraper
- python313Packages.django-filingcabinet
- python314Packages.streamlit-folium
- urlwatch
- xnldorker
- xnlinkfinder
- radicle-desktop
- python314Packages.viser
- aider-chat-full
- theharvester
- wapiti
- umap
- tandoor-recipes
- paperless-ngx

---

weblate
<pre>23.43s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_new_unit
23.13s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_rebase
23.09s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_update
19.67s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_pending_changes_preserved_on_non_translation_update
=========================== short test summary info ============================
FAILED weblate/addons/tests.py::GettextAddonTest::test_extract_pot_uses_runtime_interpreter_path_for_commands - AssertionError: &#x27;/bin/sh: warning: setlocale: LC_ALL: cann[69 chars]xt\n&#x27; !...
FAILED weblate/trans/tests/test_autofix.py::AutoFixTest::test_auto_safe_html - AssertionError: Tuples differ: ([&#x27;&lt;a title=&quot;1 &amp;gt; 0&quot;&gt;link&lt;/a&gt;&#x27;], True) != ...
FAILED weblate/wladmin/tests.py::AdminTest::test_ssh_add - AssertionError: False is not true : Couldn&#x27;t find &#x27;Could not fetch public k...
===== 3 failed, 8140 passed, 720 skipped, 36 warnings in 879.27s (0:14:39) =====
stopping postgresql
waiting for server to shut down....2026-09-16 10:49:53.161 UTC [3571] LOG:  received fast shutdown request
2026-09-16 10:49:53.173 UTC [3571] LOG:  aborting any active transactions
2026-09-16 10:49:53.177 UTC [3571] LOG:  background worker &quot;logical replication launcher&quot; (PID 3580) exited with exit code 1
2026-09-16 10:49:53.341 UTC [3575] LOG:  checkpoint complete: wrote 1854 buffers (11.3%), wrote 7 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=21.711 s, sync=0.082 s, total=21.871 s; sync files=399, longest=0.024 s, average=0.001 s; distance=40397 kB, estimate=336425 kB; lsn=0/2C4AB258, redo lsn=0/2BFC06D8
2026-09-16 10:49:53.341 UTC [3575] LOG:  shutting down
2026-09-16 10:49:53.345 UTC [3575] LOG:  checkpoint starting: shutdown immediate
2026-09-16 10:49:53.385 UTC [3575] LOG:  checkpoint complete: wrote 237 buffers (1.4%), wrote 4 SLRU buffers; 0 WAL file(s) added, 0 removed, 1 recycled; write=0.012 s, sync=0.013 s, total=0.044 s; sync files=57, longest=0.004 s, average=0.001 s; distance=5034 kB, estimate=303286 kB; lsn=0/2C4AB2D0, redo lsn=0/2C4AB2D0
2026-09-16 10:49:53.423 UTC [3571] LOG:  database system is shut down
 done
server stopped</pre>

python313Packages.torchrl
<pre>XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_sparse_coordinate_reward - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_construction_time_positions - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_reset_position_overrides - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_macro_helper_api - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_menagerie_ur5e_when_available - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_urscript_macro_smoke - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_partial_orientation_ik - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_cartesian_waypoint_ik - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
FAILED test/libs/test_mujoco.py::TestMujoco::test_microduck_example_recurrent_ppo_trains_on_whole_episodes - ModuleNotFoundError: No module named &#x27;hydra&#x27;
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_service_execution - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_service_execution_error - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[False] - AssertionError: Leaked python processes detected after collector.shutdown().
FAILED test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_attention_mask_padding[observation-tokens] - OSError: We couldn&#x27;t connect to &#x27;https://huggingface.co&#x27; to load the files,...
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[True] - AssertionError: Leaked python processes detected after collector.shutdown().
FAILED test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_attention_mask_padding[in_key1-out_key1] - OSError: We couldn&#x27;t connect to &#x27;https://huggingface.co&#x27; to load the files,...
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_cpu_affinity[1-True] - TimeoutError: Timed out while waiting for environment workers to pause.
FAILED test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_without_attention_mask - OSError: We couldn&#x27;t connect to &#x27;https://huggingface.co&#x27; to load the files,...
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
= 11 failed, 24365 passed, 3636 skipped, 10 xfailed, 43350 warnings, 34 rerun in 2338.34s (0:38:58) =</pre>
