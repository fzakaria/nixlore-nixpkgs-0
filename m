From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] playwright: 1.59.1 -> 1.60.0
Date: Mon, 22 Jun 2026 22:44:17 +0000
Message-ID: <533805.c4773759172@nixpkgs.nixlore.dev>
In-Reply-To: <533805@nixpkgs.nixlore.dev>
References: <533805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533805#issuecomment-4773759172
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533805`
Commit: `b73814f3f58440995193c04f7e1bce087bdeeee3`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 34 packages failed to build:

- froide-govplan
- froide-govplan.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-systemdspawner.dist
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-tmpauthenticator.dist
- python313Packages.jupyterhub.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-ldapauthenticator.dist
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-systemdspawner.dist
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterhub-tmpauthenticator.dist
- python314Packages.jupyterhub.dist
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
- theharvester
- theharvester.dist
- wapiti
- wapiti.dist

  :white_check_mark: 120 packages built:

- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- changedetection-io
- changedetection-io.dist
- lacus
- lacus.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-documents.dist (python313Packages.netbox-documents.dist)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- paperless-ngx
- paperless-ngx.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python313Packages.django-filer
- python313Packages.django-filer.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-polymorphic
- python313Packages.django-polymorphic.dist
- python313Packages.django-rest-polymorphic
- python313Packages.django-rest-polymorphic.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.mkdocs-swagger-ui-tag.dist
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwright-stealth.dist
- python313Packages.playwright.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.pycookiecheat
- python313Packages.pycookiecheat.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.reflex
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.django-filer
- python314Packages.django-filer.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-polymorphic
- python314Packages.django-polymorphic.dist
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-polymorphic.dist
- python314Packages.drf-spectacular
- python314Packages.drf-spectacular.dist
- python314Packages.drf-standardized-errors
- python314Packages.drf-standardized-errors.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.mkdocs-swagger-ui-tag.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwright-stealth.dist
- python314Packages.playwright.dist
- python314Packages.playwrightcapture
- python314Packages.playwrightcapture.dist
- python314Packages.pycookiecheat
- python314Packages.pycookiecheat.dist
- python314Packages.pytest-playwright
- python314Packages.pytest-playwright.dist
- python314Packages.reflex
- python314Packages.reflex.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.viser
- python314Packages.viser.dist
- pytr
- pytr.dist
- radicle-desktop
- shot-scraper
- shot-scraper.dist
- tandoor-recipes
- urlwatch
- urlwatch.dist
- xnldorker
- xnldorker.dist
- xnlinkfinder
- xnlinkfinder.dist

---

Error logs: `aarch64-darwin`

python313Packages.jupyterhub
<pre>153    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-in-a-b]
152    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-not-in]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-a]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-b]
146    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-c]
146    jupyterhub/tests/test_shares.py::test_single_shared_api[users-read:users:shares!user=SHARE_WITH-200-403]
============================= slowest 10 durations =============================
31.67s call     jupyterhub/tests/test_app.py::test_token_app
26.86s call     jupyterhub/tests/test_app.py::test_generate_config
20.89s call     jupyterhub/tests/test_app.py::test_help_all
13.04s call     jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config
11.11s call     jupyterhub/tests/test_app.py::test_show_config
10.52s call     jupyterhub/tests/test_app.py::test_revoke_blocked_users
9.28s setup    jupyterhub/tests/test_services.py::test_proxy_service
8.97s setup    jupyterhub/tests/test_internal_ssl_connections.py::test_connection_hub_wrong_certs
8.69s call     jupyterhub/tests/test_app.py::test_init_tokens
8.26s call     jupyterhub/tests/test_app.py::test_resume_spawners
=========================== short test summary info ============================
FAILED jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config - assert None == 1
==== 1 failed, 349 passed, 16 deselected, 21 warnings in 630.77s (0:10:30) =====</pre>

python314Packages.jupyterhub
<pre>152    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[users-not-in]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-a]
149    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-b]
146    jupyterhub/tests/test_shares.py::test_shared_api_list_user_group[groups-c]
146    jupyterhub/tests/test_shares.py::test_single_shared_api[users-read:users:shares!user=SHARE_WITH-200-403]
============================= slowest 10 durations =============================
35.98s call     jupyterhub/tests/test_app.py::test_token_app
27.45s call     jupyterhub/tests/test_app.py::test_generate_config
12.59s call     jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config
11.41s call     jupyterhub/tests/test_app.py::test_revoke_blocked_users
10.04s call     jupyterhub/tests/test_app.py::test_show_config
9.41s call     jupyterhub/tests/test_app.py::test_resume_spawners
8.36s setup    jupyterhub/tests/test_services.py::test_proxy_service
5.55s setup    jupyterhub/tests/test_internal_ssl_connections.py::test_connection_hub_wrong_certs
5.00s call     jupyterhub/tests/test_app.py::test_help_all
4.81s call     jupyterhub/tests/test_app.py::test_init_tokens
=========================== short test summary info ============================
FAILED jupyterhub/tests/test_app.py::test_show_config - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/bz7r3a1x3xby7ilac2ngzwr0sz...
FAILED jupyterhub/tests/test_app.py::test_raise_error_on_missing_specified_config - assert None == 1
==== 2 failed, 348 passed, 16 deselected, 23 warnings in 569.73s (0:09:29) =====</pre>
