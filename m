From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Fri, 18 Sep 2026 04:54:57 +0000
Message-ID: <540351.c5725361881@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#issuecomment-5725361881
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

  ❌ 5 packages failed to build:

- irrd
- canaille
- netboxPlugins.netbox-documents
- weblate
- weblate.tests.weblate

  ✅ 84 packages built:

- authentik
- lasuite-docs
- lasuite-drive
- lasuite-meet
- inventree
- netbox (netbox_4_6)
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-napalm-plugin
- froide-govplan
- froide
- peering-manager
- netboxPlugins.netbox-config-backup
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.django-countries
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-otp-webauthn
- python313Packages.django-tables2
- python313Packages.djoser
- pretalx
- python313Packages.drf-spectacular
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
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-otp-webauthn
- python314Packages.django-tables2
- python314Packages.djoser
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.flask-security
- python314Packages.graphene-django
- python314Packages.pylint-django
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.unicode-segmentation-rs
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- python314Packages.webauthn
- python314Packages.weblate-language-data
- python314Packages.weblate-schemas
- python313Packages.drf-standardized-errors
- python313Packages.django-filingcabinet
- python313Packages.wagtail-factories
- paperless-ngx
- umap
- tandoor-recipes

---

Error logs: `x86_64-linux`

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
========== 130 failed, 659 passed, 122 warnings in 211.61s (0:03:31) ===========
stopping postgresql
2026-09-18 04:08:40.904 UTC [1248] LOG:  received fast shutdown request
waiting for server to shut down....2026-09-18 04:08:40.906 UTC [1248] LOG:  aborting any active transactions
2026-09-18 04:08:40.910 UTC [1248] LOG:  background worker &quot;logical replication launcher&quot; (PID 1257) exited with exit code 1
2026-09-18 04:08:40.911 UTC [1252] LOG:  shutting down
2026-09-18 04:08:40.913 UTC [1252] LOG:  checkpoint starting: shutdown immediate
.2026-09-18 04:08:42.530 UTC [1252] LOG:  checkpoint complete: wrote 296 buffers (1.8%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.021 s, sync=0.999 s, total=1.619 s; sync files=23249, longest=0.008 s, average=0.001 s; distance=23539 kB, estimate=23539 kB; lsn=0/32A84C8, redo lsn=0/32A84C8
2026-09-18 04:08:42.552 UTC [1248] LOG:  database system is shut down
 done
server stopped</pre>

canaille
<pre>DEBUG    mail.log:smtp.py:1434 DATA readline: b&#x27;\r\n&#x27;
SECURITY canaille:logging.py:46 Changed password in settings for user
DEBUG    mail.log:smtp.py:1434 DATA readline: b&#x27;\r\n&#x27;
DEBUG    mail.log:smtp.py:1434 DATA readline: b&#x27;            &lt;tr style=3D&quot;margin: 0; border-radius: 0; text-align:center; bord=\r\n&#x27;
DEBUG    mail.log:smtp.py:1434 DATA readline: b&#x27;er-left: 1px solid #d4d4d5; border-right: 1px solid #d4d4d5; border-bottom: 1=\r\n&#x27;
DEBUG    mail.log:smtp.py:1434 DATA readline: b&#x27;px solid #d4d4d5;&quot;&gt;\r\n&#x27;
DEBUG    mail.log:smtp.py:1434 DATA readline: b&#x27;                &lt;td style=3D&quot;background: #e0e1e2; width:50%; border-radius: 0=\r\n&#x27;
DEBUG    mail.log:smtp.py:1434 DATA readline: b&#x27; 0 0 .3rem;&quot;&gt;\r\n&#x27;
=============================== warnings summary ===============================
tests/scim/test_client.py: 1344 warnings
tests/scim/test_errors.py: 40 warnings
tests/scim/test_patch.py: 208 warnings
tests/scim/test_scim_tester.py: 1716 warnings
  /nix/store/chcwl56qy4jx8j282d1d2y6sz3d5fgvr-python3.14-scim2-client-0.7.5/lib/python3.14/site-packages/scim2_client/client.py:329: DeprecationWarning: Resource.get_by_payload is deprecated, use scim2_models.get_model_by_payload instead. Will be removed in 0.8.0.
    actual_type = Resource.get_by_payload(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/core/test_profile_settings_password.py::test_compromised_password_validator_with_failure_of_api_request_and_success_mail_to_admin_from_settings_form[sql:sqlite] - assert (&#x27;canaille&#x27;, 20, &#x27;The mail has been sent correctly.&#x27;) in [(&#x27;canaille...
==== 1 failed, 3897 passed, 85 skipped, 3308 warnings in 652.48s (0:10:52) =====</pre>

weblate
<pre>52.85s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_conflict
42.11s call     weblate/trans/tests/test_component.py::ComponentTest::test_maintenance_po_mercurial
41.58s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_more_changes
39.23s call     weblate/trans/tests/test_edit.py::EditMercurialTest::test_bilingual_new_plural_unit
37.53s call     weblate/trans/tests/test_backups.py::BackupsTest::test_restore_mercurial_metadata_allowlist
37.16s call     weblate/trans/tests/test_remote.py::MercurialMultiRepoTest::test_commit_policy_mono
35.71s call     weblate/api/tests.py::OpenAPITest::test_action_nested_list_schema_matches_runtime_behavior
=========================== short test summary info ============================
FAILED weblate/fonts/tests/test_models.py::FontModelTest::test_cleanup - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/data...
==== 1 failed, 10916 passed, 873 skipped, 51 warnings in 2835.12s (0:47:15) ====
stopping postgresql
waiting for server to shut down....2026-09-18 04:54:46.007 UTC [3783] LOG:  received fast shutdown request
2026-09-18 04:54:46.010 UTC [3783] LOG:  aborting any active transactions
2026-09-18 04:54:46.011 UTC [3783] LOG:  background worker &quot;logical replication launcher&quot; (PID 3792) exited with exit code 1
2026-09-18 04:54:46.014 UTC [3787] LOG:  shutting down
2026-09-18 04:54:46.015 UTC [3787] LOG:  checkpoint starting: shutdown immediate
2026-09-18 04:54:46.512 UTC [3787] LOG:  checkpoint complete: wrote 1317 buffers (8.0%), wrote 8 SLRU buffers; 0 WAL file(s) added, 1 removed, 0 recycled; write=0.014 s, sync=0.475 s, total=0.498 s; sync files=314, longest=0.004 s, average=0.002 s; distance=17816 kB, estimate=162822 kB; lsn=0/46957258, redo lsn=0/46957258
2026-09-18 04:54:46.570 UTC [3783] LOG:  database system is shut down
 done
server stopped</pre>
