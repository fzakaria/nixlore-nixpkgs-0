From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-26.05] weblate: 5.17 -> 2026.6.1
Date: Tue, 16 Jun 2026 18:48:08 +0000
Message-ID: <531965.c4722203726@nixpkgs.nixlore.dev>
In-Reply-To: <531965@nixpkgs.nixlore.dev>
References: <531965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531965#issuecomment-4722203726
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't really tell why the build failures are shown, especially since all of these are dependencies of Weblate, which builds. But I build all attributes manually and confirmed they build.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531965`
Commit: `bb245a0d50e9142a2e4c2d565ced3cc777a3389b`

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- python313Packages.opentelemetry-instrumentation-psycopg
- python313Packages.social-auth-app-django
- python313Packages.social-auth-core
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python313Packages.weblate-schemas
- python314Packages.opentelemetry-instrumentation-psycopg
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.weblate-language-data
- python314Packages.weblate-schemas

  :white_check_mark: 25 packages built:

- netbox
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- peering-manager
- python313Packages.djoser
- python314Packages.djoser
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- umap
- weblate
