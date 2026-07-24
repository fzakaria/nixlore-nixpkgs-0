From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quart: 0.20.0 -> 0.21.0
Date: Fri, 24 Jul 2026 14:23:17 +0000
Message-ID: <545241.c5070896309@nixpkgs.nixlore.dev>
In-Reply-To: <545241@nixpkgs.nixlore.dev>
References: <545241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545241#issuecomment-5070896309
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545241`
Commit: `2f99d4b2419e39067931930247668418cfed0a54`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- netbox_4_4
- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm

  :x: 2 packages failed to build:

- dyndnsc
- netboxPlugins.netbox-custom-objects

  :white_check_mark: 51 packages built:

- dep-scan
- gerbolyze
- netbox (netbox_4_5)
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
- python313Packages.aioprometheus
- python313Packages.cross-web
- python313Packages.ds-server-lib
- python313Packages.gerbonara
- python313Packages.json-logging
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.quart
- python313Packages.quart-cors
- python313Packages.quart-schema
- python313Packages.quart-trio
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.aioprometheus
- python314Packages.cross-web
- python314Packages.ds-server-lib
- python314Packages.gerbonara
- python314Packages.json-logging
- python314Packages.quart
- python314Packages.quart-cors
- python314Packages.quart-schema
- python314Packages.quart-trio
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django

---

dyndnsc
<pre>ImportError while importing test module &#x27;/build/source/dyndnsc/tests/test_conf.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dyndnsc/tests/test_conf.py:10: in &lt;module&gt;
    from dyndnsc.conf import get_configuration, collect_config
dyndnsc/conf.py:10: in &lt;module&gt;
    from .resources import get_filename, PRESETS_INI
dyndnsc/resources/__init__.py:9: in &lt;module&gt;
    from pkg_resources import resource_stream as _resstream  # @UnresolvedImport
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
=========================== short test summary info ============================
ERROR dyndnsc/tests/resources/test_resources.py
ERROR dyndnsc/tests/test_cli.py
ERROR dyndnsc/tests/test_conf.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 6 deselected, 3 errors in 0.96s ========================</pre>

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
