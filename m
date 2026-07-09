From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] playwright: 1.59.1 -> 1.61.1
Date: Thu, 09 Jul 2026 05:37:05 +0000
Message-ID: <539818.c4921901089@nixpkgs.nixlore.dev>
In-Reply-To: <539818@nixpkgs.nixlore.dev>
References: <539818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539818#issuecomment-4921901089
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539818`
Commit: `63449ad88091f8fb0cd11d85842ec1500448ffa2`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 2 packages failed to build:

- froide-govplan
- wapiti

  :white_check_mark: 78 packages built:

- aider-chat-with-playwright
- changedetection-io
- lacus
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- paperless-ngx
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python313Packages.batchspawner
- python313Packages.django-filer
- python313Packages.django-filingcabinet
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.dockerspawner
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.great-tables
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.lacuscore
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.oauthenticator
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwrightcapture
- python313Packages.pycookiecheat
- python313Packages.pytest-playwright
- python313Packages.reflex
- python313Packages.shiny
- python313Packages.strawberry-django
- python313Packages.streamlit-folium
- python313Packages.viser
- python314Packages.batchspawner
- python314Packages.django-filer
- python314Packages.django-filingcabinet
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.dockerspawner
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.great-tables
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.lacuscore
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.oauthenticator
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwrightcapture
- python314Packages.pycookiecheat
- python314Packages.pytest-playwright
- python314Packages.reflex
- python314Packages.shiny
- python314Packages.streamlit-folium
- python314Packages.viser
- pytr
- radicle-desktop
- shot-scraper
- tandoor-recipes
- theharvester
- urlwatch
- xnldorker
- xnlinkfinder

---
wapiti: dependency failure
  wapiti itself did not produce the failure. Rebuilding it directly showed its dependency python3.13-wapiti-arsenic-28.5 fails runtime
  dependency checking:

  packaging<26.0,>=23.0 not satisfied by version 26.1

  wapiti depends on both packaging, playwright, and wapiti-arsenic, but the actual failure is the wapiti-arsenic packaging constraint, not Playwright.

  froide-govplan: transitive weasyprint failure
  froide-govplan depends on froide, and froide depends on weasyprint. Direct rebuild showed python3.13-weasyprint segfaults during pytestCheckPhase, in tests/test_acid2.py::test_acid2, through weasyprint/text/line_break.py.
