From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] weblate: 5.17 -> 2026.6.1
Date: Tue, 26 May 2026 01:20:15 +0000
Message-ID: <520436.c4538774829@nixpkgs.nixlore.dev>
In-Reply-To: <520436@nixpkgs.nixlore.dev>
References: <520436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520436#issuecomment-4538774829
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520436 --additional-package weblate.tests`
Commit: `1bb74666d1a342c4d26e64957338202145cacf9c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 2 packages failed to build:

- weblate
- weblate.tests.weblate

  :white_check_mark: 39 packages built:

- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- peering-manager
- python313Packages.djoser
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python313Packages.weblate-schemas
- python314Packages.djoser
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.weblate-language-data
- python314Packages.weblate-schemas
- umap

---

weblate
<pre>27.91s call     weblate/trans/tests/test_edit.py::EditMercurialTest::test_new_unit
27.05s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_conflict
24.50s call     weblate/trans/tests/test_edit.py::EditMercurialTest::test_new_plural_unit
21.12s call     weblate/trans/tests/test_edit.py::EditMercurialTest::test_edit
19.84s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_new_unit
19.78s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_deleted_unit
19.75s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_deleted_stale_unit
=========================== short test summary info ============================
FAILED weblate/addons/tests.py::WebhooksAddonTest::test_form - AssertionError: False is not true : Couldn&#x27;t find &#x27;Installed 1 add-on&#x27; in t...
==== 1 failed, 7659 passed, 705 skipped, 32 warnings in 1469.98s (0:24:29) =====
stopping postgresql
waiting for server to shut down....2026-05-26 01:19:28.214 UTC [3360] LOG:  received fast shutdown request
2026-05-26 01:19:28.216 UTC [3360] LOG:  aborting any active transactions
2026-05-26 01:19:28.217 UTC [3360] LOG:  background worker &quot;logical replication launcher&quot; (PID 3366) exited with exit code 1
2026-05-26 01:19:28.219 UTC [3361] LOG:  shutting down
2026-05-26 01:19:28.220 UTC [3361] LOG:  checkpoint starting: shutdown immediate
2026-05-26 01:19:28.520 UTC [3361] LOG:  checkpoint complete: wrote 826 buffers (5.0%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.006 s, sync=0.289 s, total=0.302 s; sync files=272, longest=0.002 s, average=0.002 s; distance=11216 kB, estimate=146981 kB; lsn=0/28693220, redo lsn=0/28693220
2026-05-26 01:19:28.538 UTC [3360] LOG:  database system is shut down
 done
server stopped</pre>
