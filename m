From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Fri, 24 Jul 2026 23:30:59 +0000
Message-ID: <529086.c5075551668@nixpkgs.nixlore.dev>
In-Reply-To: <529086@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#issuecomment-5075551668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529086`
Commit: `0595fb2f6b21c44f36b4d61236d4ec1fd721b05f`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- docling-serve
- python313Packages.django-vtasks
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.django-vtasks
- python314Packages.docling-jobkit
- python314Packages.docling-serve

  :x: 8 packages failed to build:

- apache-airflow
- azure-cli-extensions.acrcssc
- devtoolbox
- inventree
- litellm
- netboxPlugins.netbox-custom-objects
- python313Packages.hikari-crescent
- python314Packages.hikari-crescent

  :white_check_mark: 65 packages built:

- buildbot
- buildbot-full
- buildbot-ui
- glitchtip
- home-assistant-custom-components.xiaomi_miot
- langgraph-cli
- mailman-web
- mailmanPackages.hyperkitty
- netbox
- netboxPlugins.netbox-attachments (python314Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python314Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python314Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python314Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python314Packages.netbox-topology-views)
- peering-manager
- python313Packages.croniter
- python313Packages.django-q2
- python313Packages.django-rq
- python313Packages.django-tasks
- python313Packages.langgraph-cli
- python313Packages.langgraph-runtime-inmem
- python313Packages.modelsearch
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.python-miio
- python313Packages.rq
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.croniter
- python314Packages.django-q2
- python314Packages.django-rq
- python314Packages.django-tasks
- python314Packages.langgraph-cli
- python314Packages.langgraph-runtime-inmem
- python314Packages.modelsearch
- python314Packages.python-miio
- python314Packages.rq
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- qbit-manage
- recon-ng
- tests.home-assistant-components.xiaomi_miio

---

Error logs: `x86_64-linux`

azure-cli-extensions.acrcssc
<pre>Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for acrcssc-1.0.0b5-py3-none-any.whl
  - oras==0.2.25 not satisfied by version 0.2.42
  - croniter~=3.0.0 not satisfied by version 6.2.4
  - oras==0.2.25 not satisfied by version 0.2.42
  - croniter~=3.0.0 not satisfied by version 6.2.4</pre>

inventree
<pre>Updated barcode data for 1 StockItem objects
No currency codes found in configuration file - skipping migration
.2026-07-24T22:47:02.765147Z [warning  ] plugin.registry.with_mixin: Database not ready [inventree]
2026-07-24 22:47:02,765 WARNING {&#x27;event&#x27;: &#x27;plugin.registry.with_mixin: Database not ready&#x27;, &#x27;timestamp&#x27;: &#x27;2026-07-24T22:47:02.765147Z&#x27;, &#x27;logger&#
x27;: &#x27;inventree&#x27;, &#x27;level&#x27;: &#x27;warning&#x27;}
Updated barcode data for 1 StockItem objects
No currency codes found in configuration file - skipping migration
.2026-07-24T22:48:55.436391Z [warning  ] plugin.registry.with_mixin: Database not ready [inventree]
2026-07-24 22:48:55,436 WARNING {&#x27;event&#x27;: &#x27;plugin.registry.with_mixin: Database not ready&#x27;, &#x27;timestamp&#x27;: &#x27;2026-07-24T22:48:55.436391Z&#x27;, &#x27;logger&#
x27;: &#x27;inventree&#x27;, &#x27;level&#x27;: &#x27;warning&#x27;}
Found 1 StockItemTestResult objects with bad templates...
Updating 1 missing templates...
No currency codes found in configuration file - skipping migration
.
--- Updated &#x27;pathstring&#x27; for 4 StockLocation objects ---

No currency codes found in configuration file - skipping migration
.No currency codes found in configuration file - skipping migration
.No currency codes found in configuration file - skipping migration

Marking 1 Part objects as &#x27;testable&#x27;
Terminated                 /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 ./manage.py test --parallel --failfast</pre>

netboxPlugins.netbox-custom-objects
<pre>Traceback (most recent call last):
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for netbox-custom-objects</pre>
