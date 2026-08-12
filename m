From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyinstrument: 5.1.2 -> 5.1.3
Date: Wed, 12 Aug 2026 08:38:18 +0000
Message-ID: <548874.c5264379926@nixpkgs.nixlore.dev>
In-Reply-To: <548874@nixpkgs.nixlore.dev>
References: <548874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548874#issuecomment-5264379926
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548874`
Commit: `1401b593857fa84c3c2f7ff823e5f10e12bd4420`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- netboxPlugins.netbox-custom-objects

  :white_check_mark: 34 packages built:

- glances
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
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.pyinstrument
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.pyinstrument
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django

---

netboxPlugins.netbox-custom-objects
<pre>Traceback (most recent call last):
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for netbox-custom-objects</pre>
