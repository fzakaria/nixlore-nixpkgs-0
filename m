From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] python3Packages.daphne: 4.2.1 -> 4.2.2
Date: Fri, 12 Jun 2026 22:16:39 +0000
Message-ID: <530466.r4489510980@nixpkgs.nixlore.dev>
In-Reply-To: <530466@nixpkgs.nixlore.dev>
References: <530466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530466#pullrequestreview-4489510980
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Failures do not seem to be new.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530466`
Commit: `7dc6b5effdacb037a5370f9e3c954c96027ebdbf`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 6 packages failed to build:

- python313Packages.channels
- python313Packages.channels-redis
- python313Packages.daphne
- python314Packages.channels
- python314Packages.channels-redis
- python314Packages.daphne

  :white_check_mark: 27 packages built:

- authentik
- froide
- froide-govplan
- netbox (netbox_4_5)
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
- paperless-ngx
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- umap

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
