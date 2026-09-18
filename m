From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Fri, 18 Sep 2026 01:40:50 +0000
Message-ID: <540351.c5723741591@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#issuecomment-5723741591
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540351 --additional-package weblate.tests`
Commit: `b3de63a1380b14bbb32fc541d0db44bf993bdd4b`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 3 packages failed to build:

- irrd
- weblate
- weblate.tests.weblate

  ✅ 86 packages built:

- authentik
- lasuite-docs
- lasuite-drive
- canaille
- lasuite-meet
- netbox (netbox_4_6)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- froide
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-documents
- inventree
- froide-govplan
- netboxPlugins.netbox-bgp
- peering-manager
- netboxPlugins.netbox-lists
- pgadmin4
- pgadmin4-desktopmode
- pretalx
- python313Packages.django-countries
- python313Packages.django-otp-webauthn
- python313Packages.django-tables2
- python313Packages.djoser
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.flask-security
- python313Packages.graphene-django
- python313Packages.pylint-django
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.unicode-segmentation-rs
- pretix
- python313Packages.wagtail
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python313Packages.webauthn
- python313Packages.weblate-language-data
- python313Packages.weblate-schemas
- python314Packages.django-countries
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-otp-webauthn
- python314Packages.django-tables2
- python314Packages.djoser
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.django-filingcabinet
- python314Packages.graphene-django
- python314Packages.flask-security
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python314Packages.django-filter
- python314Packages.pylint-django
- python314Packages.unicode-segmentation-rs
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.wagtail
- python314Packages.wagtail-modeladmin
- python314Packages.webauthn
- python314Packages.weblate-language-data
- python314Packages.weblate-schemas
- python314Packages.wagtail-factories
- python313Packages.django-filingcabinet
- python314Packages.wagtail-localize
- python313Packages.wagtail-factories
- paperless-ngx
- tandoor-recipes
- umap

---

irrd
<pre>FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_mntner_does_not_exist - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_mfa_requirement - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_render_form - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_valid_submit - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_password - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_token_or_unknown_id - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_missing_confirm - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestSecurityHeaders::test_cookie_uses_host_prefix_and_security_attributes - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestCacheControlNoStore::test_session_bearing_response_is_no_store - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
========== 130 failed, 659 passed, 122 warnings in 141.21s (0:02:21) ===========
stopping postgresql
waiting for server to shut down....2026-09-18 00:50:09.053 UTC [1248] LOG:  received fast shutdown request
2026-09-18 00:50:09.058 UTC [1248] LOG:  aborting any active transactions
2026-09-18 00:50:09.070 UTC [1248] LOG:  background worker &quot;logical replication launcher&quot; (PID 1257) exited with exit code 1
2026-09-18 00:50:09.071 UTC [1252] LOG:  shutting down
2026-09-18 00:50:09.078 UTC [1252] LOG:  checkpoint starting: shutdown immediate
.2026-09-18 00:50:10.193 UTC [1252] LOG:  checkpoint complete: wrote 359 buffers (2.2%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.014 s, sync=0.510 s, total=1.122 s; sync files=23249, longest=0.007 s, average=0.001 s; distance=23128 kB, estimate=23128 kB; lsn=0/32416E0, redo lsn=0/32416E0
2026-09-18 00:50:10.212 UTC [1248] LOG:  database system is shut down
 done
server stopped</pre>

weblate
<pre>45.15s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_background_update_uses_bot_user
42.70s call     weblate/trans/tests/test_files.py::ImportAddTest::test_import
37.23s call     weblate/trans/tests/test_edit.py::EditMercurialTest::test_new_unit
34.20s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_more_changes
34.09s call     weblate/trans/tests/test_commands.py::ImportProjectTest::test_import_mercurial
32.98s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_conflict
30.74s call     weblate/trans/tests/test_edit.py::EditMercurialTest::test_new_plural_unit
=========================== short test summary info ============================
FAILED weblate/fonts/tests/test_models.py::FontModelTest::test_cleanup - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/data...
==== 1 failed, 10916 passed, 873 skipped, 51 warnings in 2165.31s (0:36:05) ====
stopping postgresql
waiting for server to shut down....2026-09-18 01:25:21.533 UTC [3783] LOG:  received fast shutdown request
2026-09-18 01:25:21.562 UTC [3783] LOG:  aborting any active transactions
2026-09-18 01:25:21.563 UTC [3783] LOG:  background worker &quot;logical replication launcher&quot; (PID 3792) exited with exit code 1
2026-09-18 01:25:21.565 UTC [3787] LOG:  shutting down
2026-09-18 01:25:21.605 UTC [3787] LOG:  checkpoint starting: shutdown immediate
2026-09-18 01:25:21.897 UTC [3787] LOG:  checkpoint complete: wrote 1062 buffers (6.5%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.010 s, sync=0.279 s, total=0.332 s; sync files=263, longest=0.003 s, average=0.002 s; distance=10342 kB, estimate=168105 kB; lsn=0/44C354A8, redo lsn=0/44C354A8
2026-09-18 01:25:21.923 UTC [3783] LOG:  database system is shut down
 done
server stopped</pre>
