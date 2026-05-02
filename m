From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcc: replace usage of libgcc.lib with libgcc
Date: Sat, 02 May 2026 22:06:45 +0000
Message-ID: <515911.c4364822942@nixpkgs.nixlore.dev>
In-Reply-To: <515911@nixpkgs.nixlore.dev>
References: <515911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515911#issuecomment-4364822942
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515911`
Commit: [`d00a55693e7e1aaf804c4d780ac9ceb69fc8bbcf`](https://github.com/NixOS/nixpkgs/commit/d00a55693e7e1aaf804c4d780ac9ceb69fc8bbcf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d00a55693e7e1aaf804c4d780ac9ceb69fc8bbcf..pull/515911/head))
Merge: [`aff47f9ed1f509085d4c637ad957dba3f1ba01b6`](https://github.com/NixOS/nixpkgs/commit/aff47f9ed1f509085d4c637ad957dba3f1ba01b6)

Logs: https://github.com/hatch01/nixpkgs-review-gha/actions/runs/25257193579

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 5 packages failed to build:

- authentik
- intel-oneapi.base
- intel-oneapi.hpc
- inventree
- inventree.dist

  :white_check_mark: 116 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- airtame
- d2
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- linkwarden
- netbox (netbox_4_5)
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- pinnwand
- pinnwand.dist
- plasticscm-client-complete
- plasticscm-client-core
- plasticscm-client-gui
- playwright-mcp
- playwright-test
- pretalx
- pretalx.dist
- pretalx.static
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
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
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
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.pytest-playwright
- python314Packages.pytest-playwright.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- radicle-desktop
- tandoor-recipes
- umap
- umap.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

intel-oneapi.base
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

intel-oneapi.hpc
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

inventree
<pre>  File &quot;/build/source/src/backend/InvenTree/InvenTree/unit_test.py&quot;, line 513, in query
    self.assertLessEqual(dt, max_query_time)
    ^^^^^^^^^^^^^^^
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/unittest/case.py&quot;, line 1285, in assertLessEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 8.897673606872559 not less than or equal to 7.5

----------------------------------------------------------------------
Ran 403 tests in 159.265s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 7 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- authentik
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- umap
- umap.dist

  :white_check_mark: 108 packages built:

- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- airtame
- d2
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- inventree
- inventree.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_5)
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- pinnwand
- pinnwand.dist
- playwright-mcp
- playwright-test
- pretalx
- pretalx.dist
- pretalx.static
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
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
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
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.pytest-playwright
- python314Packages.pytest-playwright.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- radicle-desktop
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
