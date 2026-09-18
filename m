From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Fri, 18 Sep 2026 11:26:15 +0000
Message-ID: <540351.c5729312084@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#issuecomment-5729312084
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540351`
Commit: `3d5114ff3da4ed2e5f2e546058c85e4068162b44`

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- irrd

  ✅ 87 packages built:

- authentik
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netbox (netbox_4_6)
- canaille
- pgadmin4
- netboxPlugins.netbox-floorplan-plugin
- inventree
- pgadmin4-desktopmode
- netboxPlugins.netbox-bgp
- python313Packages.django-countries
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-otp-webauthn
- python313Packages.django-tables2
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-qrcode
- python313Packages.flask-security
- python313Packages.pylint-django
- netboxPlugins.netbox-interface-synchronization
- python313Packages.graphene-django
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
- netboxPlugins.netbox-lifecycle
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-otp-webauthn
- python314Packages.django-tables2
- netboxPlugins.netbox-data-flows
- pretalx
- python314Packages.drf-spectacular
- python314Packages.flask-security
- python314Packages.graphene-django
- python314Packages.pylint-django
- python314Packages.drf-standardized-errors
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
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-reorder-rack
- pretix
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-custom-objects
- weblate
- python313Packages.social-auth-core
- python313Packages.social-auth-app-django
- python313Packages.djoser
- python314Packages.social-auth-app-django
- peering-manager
- python314Packages.djoser
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- netboxPlugins.netbox-documents
- tandoor-recipes
- lasuite-meet
- lasuite-drive
- python314Packages.django-filingcabinet
- python313Packages.django-filingcabinet
- lasuite-docs
- froide
- froide-govplan
- paperless-ngx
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
========== 130 failed, 659 passed, 122 warnings in 161.69s (0:02:41) ===========
stopping postgresql
waiting for server to shut down...2026-09-18 10:27:56.273 UTC [1247] LOG:  received fast shutdown request
.2026-09-18 10:27:56.273 UTC [1247] LOG:  aborting any active transactions
2026-09-18 10:27:56.277 UTC [1247] LOG:  background worker &quot;logical replication launcher&quot; (PID 1256) exited with exit code 1
2026-09-18 10:27:56.283 UTC [1251] LOG:  shutting down
2026-09-18 10:27:56.283 UTC [1251] LOG:  checkpoint starting: shutdown immediate
2026-09-18 10:27:57.086 UTC [1251] LOG:  checkpoint complete: wrote 347 buffers (2.1%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.008 s, sync=0.096 s, total=0.803 s; sync files=23249, longest=0.002 s, average=0.001 s; distance=23483 kB, estimate=23483 kB; lsn=0/329A4C0, redo lsn=0/329A4C0
2026-09-18 10:27:57.103 UTC [1247] LOG:  database system is shut down
 done
server stopped</pre>
