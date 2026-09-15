From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Tue, 15 Sep 2026 10:44:08 +0000
Message-ID: <540351.c5678884065@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#issuecomment-5678884065
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540351`
Commit: `de7e9983c92a16f09554bed15dac6676f5c608a7`

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- irrd

  ✅ 86 packages built:

- authentik
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netbox (netbox_4_6)
- canaille
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-floorplan-plugin
- lasuite-meet
- lasuite-drive
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-interface-synchronization
- lasuite-docs
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- python313Packages.django-filter
- python313Packages.django-otp-webauthn
- python313Packages.flask-security
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- netboxPlugins.netbox-inventory
- python313Packages.django-countries
- python313Packages.pylint-django
- python313Packages.graphene-django
- python313Packages.django-tables2
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.unicode-segmentation-rs
- python313Packages.wagtail-factories
- python313Packages.djoser
- python313Packages.weblate-schemas
- pretalx
- python313Packages.wagtail
- python313Packages.drf-spectacular
- python313Packages.wagtail-localize
- python313Packages.drf-standardized-errors
- python314Packages.django-filter
- python313Packages.webauthn
- peering-manager
- python314Packages.djoser
- python314Packages.flask-security
- pretix
- python313Packages.translate-toolkit
- python314Packages.django-countries
- python314Packages.pylint-django
- python314Packages.drf-spectacular
- python314Packages.django-tables2
- python314Packages.django-otp-webauthn
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.graphene-django
- python314Packages.social-auth-core
- python314Packages.webauthn
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- python314Packages.weblate-schemas
- python314Packages.wagtail
- python314Packages.social-auth-app-django
- python314Packages.drf-standardized-errors
- python314Packages.wagtail-factories
- python313Packages.weblate-language-data
- python313Packages.wagtail-modeladmin
- python313Packages.translation-finder
- inventree
- umap
- tandoor-recipes
- python314Packages.django-filingcabinet
- paperless-ngx
- python313Packages.django-filingcabinet
- python314Packages.unicode-segmentation-rs
- python314Packages.translate-toolkit
- python314Packages.weblate-language-data
- python314Packages.translation-finder
- froide-govplan
- froide
- weblate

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
========== 130 failed, 659 passed, 122 warnings in 146.32s (0:02:26) ===========
stopping postgresql
waiting for server to shut down....2026-09-15 09:47:41.270 UTC [1247] LOG:  received fast shutdown request
2026-09-15 09:47:41.270 UTC [1247] LOG:  aborting any active transactions
2026-09-15 09:47:41.272 UTC [1247] LOG:  background worker &quot;logical replication launcher&quot; (PID 1256) exited with exit code 1
2026-09-15 09:47:41.276 UTC [1251] LOG:  shutting down
2026-09-15 09:47:41.276 UTC [1251] LOG:  checkpoint starting: shutdown immediate
2026-09-15 09:47:42.024 UTC [1251] LOG:  checkpoint complete: wrote 350 buffers (2.1%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.010 s, sync=0.104 s, total=0.748 s; sync files=23249, longest=0.001 s, average=0.001 s; distance=23048 kB, estimate=23048 kB; lsn=0/322D7B8, redo lsn=0/322D7B8
2026-09-15 09:47:42.041 UTC [1247] LOG:  database system is shut down
 done
server stopped</pre>

irrd is broken on master too.
