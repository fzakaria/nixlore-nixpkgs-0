From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Mon, 14 Sep 2026 20:45:00 +0000
Message-ID: <540351.c5670557520@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#issuecomment-5670557520
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540351`
Commit: `9bcf1a6e085738189e9114fea43cede0dd910b45`

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- irrd

  ✅ 86 packages built:

- authentik
- canaille
- froide
- froide-govplan
- inventree
- lasuite-docs
- lasuite-drive
- lasuite-meet
- netbox (netbox_4_6)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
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
- paperless-ngx
- peering-manager
- pgadmin4
- pgadmin4-desktopmode
- pretalx
- pretix
- python313Packages.django-countries
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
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
- python313Packages.wagtail
- python313Packages.wagtail-factories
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
- tandoor-recipes
- umap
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
========== 130 failed, 659 passed, 122 warnings in 210.31s (0:03:30) ===========
stopping postgresql
waiting for server to shut down....2026-09-14 19:40:12.587 UTC [1247] LOG:  received fast shutdown request
2026-09-14 19:40:12.587 UTC [1247] LOG:  aborting any active transactions
2026-09-14 19:40:12.598 UTC [1247] LOG:  background worker &quot;logical replication launcher&quot; (PID 1256) exited with exit code 1
2026-09-14 19:40:12.602 UTC [1251] LOG:  shutting down
2026-09-14 19:40:12.602 UTC [1251] LOG:  checkpoint starting: shutdown immediate
.2026-09-14 19:40:14.068 UTC [1251] LOG:  checkpoint complete: wrote 298 buffers (1.8%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.046 s, sync=0.568 s, total=1.467 s; sync files=23249, longest=0.005 s, average=0.001 s; distance=23567 kB, estimate=23567 kB; lsn=0/32AF270, redo lsn=0/32AF270
2026-09-14 19:40:14.089 UTC [1247] LOG:  database system is shut down
 done
server stopped</pre>

irrd is broken on master too.
