From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.playwright: update hash, playwright-webkit: add missing libmanette
Date: Wed, 16 Sep 2026 12:01:19 +0000
Message-ID: <563824.c5697079133@nixpkgs.nixlore.dev>
In-Reply-To: <563824@nixpkgs.nixlore.dev>
References: <563824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563824#issuecomment-5697079133
X-GitHub-Login: GaetanLepage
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

- python313Packages.torchrl
- weblate

  ✅ 106 packages built:

- d2
- lacus
- aider-chat-with-playwright
- froide
- adscan
- lasuite-meet
- netbox (netbox_4_6)
- netboxPlugins.netbox-bgp
- lasuite-drive
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-topology-views
- froide-govplan
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-security
- openhack
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-interface-synchronization
- lasuite-docs
- netboxPlugins.netbox-inventory
- playwright-test
- playwright-mcp
- pinnwand
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-plugin-prometheus-sd
- inventree
- netboxPlugins.netbox-contract
- python313Packages.playwright
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.pycookiecheat
- python313Packages.jupyterhub
- python313Packages.oauthenticator
- python313Packages.playwright-stealth
- netboxPlugins.netbox-napalm-plugin
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.pytest-playwright
- python313Packages.django-polymorphic
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.tf-playwright-stealth
- python313Packages.django-filer
- python314Packages.django-filer
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python313Packages.batchspawner
- python313Packages.jupyterhub-systemdspawner
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.django-filingcabinet
- python313Packages.viser
- python313Packages.dockerspawner
- netboxPlugins.netbox-config-backup
- changedetection-io
- peering-manager
- aider-chat-full
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwrightcapture
- python314Packages.pycookiecheat
- python314Packages.pytest-playwright
- python314Packages.mkdocs-swagger-ui-tag
- python313Packages.django-rest-polymorphic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.tf-playwright-stealth
- python313Packages.shiny
- python313Packages.great-tables
- python314Packages.jupyterhub
- python314Packages.dockerspawner
- subcat
- python314Packages.lacuscore
- python314Packages.jupyterhub-systemdspawner
- python314Packages.strawberry-graphql-django
- python314Packages.shiny
- pretalx
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.great-tables
- python314Packages.jupyterhub-tmpauthenticator
- shot-scraper
- python314Packages.viser
- authentik
- python314Packages.oauthenticator
- pytr
- xnlinkfinder
- python314Packages.batchspawner
- xnldorker
- urlwatch
- python313Packages.django-filingcabinet
- radicle-desktop
- python313Packages.streamlit-folium
- python313Packages.strawberry-graphql-django
- python314Packages.streamlit-folium
- python313Packages.playwrightcapture
- umap
- theharvester
- python313Packages.reflex
- python313Packages.lacuscore
- python314Packages.reflex
- wapiti
- paperless-ngx
- tandoor-recipes

---

weblate
<pre>16.58s setup    weblate/formats/tests/test_exporters.py::StringsExporterTest::test_has_get_storage
16.54s setup    weblate/billing/tests.py::BillingTest::test_no_libre_alert_omits_component_alerts
16.38s setup    weblate/formats/tests/test_convert.py::WXLFormatTest::test_flags
16.35s setup    weblate/formats/tests/test_exporters.py::MoExporterTest::test_unit_special
16.31s setup    weblate/accounts/tests/test_registration.py::RegistrationLegalTestCase::test_register_redirects_authenticated_get
16.25s setup    weblate/api/tests.py::MemoryAPITest::test_get_scoped_queryset_uses_project_subquery_on_default
=========================== short test summary info ============================
FAILED weblate/trans/tests/test_autofix.py::AutoFixTest::test_auto_safe_html - AssertionError: Tuples differ: ([&#x27;&lt;a title=&quot;1 &amp;gt; 0&quot;&gt;link&lt;/a&gt;&#x27;], True) != ...
===== 1 failed, 8142 passed, 720 skipped, 36 warnings in 333.65s (0:05:33) =====
stopping postgresql
waiting for server to shut down....2026-09-16 10:12:30.270 UTC [3568] LOG:  received fast shutdown request
2026-09-16 10:12:30.270 UTC [3568] LOG:  aborting any active transactions
2026-09-16 10:12:30.272 UTC [3568] LOG:  background worker &quot;logical replication launcher&quot; (PID 3577) exited with exit code 1
2026-09-16 10:12:30.429 UTC [3572] LOG:  checkpoint complete: wrote 2900 buffers (17.7%), wrote 47 SLRU buffers; 0 WAL file(s) added, 0 removed, 33 recycled; write=258.135 s, sync=0.120 s, total=258.286 s; sync files=43548, longest=0.001 s, average=0.001 s; distance=534277 kB, estimate=534277 kB; lsn=0/37A41B28, redo lsn=0/221274C8
2026-09-16 10:12:30.431 UTC [3572] LOG:  shutting down
2026-09-16 10:12:30.432 UTC [3572] LOG:  checkpoint starting: shutdown immediate
2026-09-16 10:12:31.254 UTC [3572] LOG:  checkpoint complete: wrote 6036 buffers (36.8%), wrote 22 SLRU buffers; 0 WAL file(s) added, 0 removed, 21 recycled; write=0.047 s, sync=0.531 s, total=0.823 s; sync files=1891, longest=0.002 s, average=0.001 s; distance=353385 kB, estimate=516188 kB; lsn=0/37A41BA0, redo lsn=0/37A41BA0
.2026-09-16 10:12:31.287 UTC [3568] LOG:  database system is shut down
 done
server stopped</pre>
