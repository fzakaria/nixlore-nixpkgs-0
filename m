From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daphne: 4.2.1 -> 4.2.2
Date: Mon, 08 Jun 2026 00:28:04 +0000
Message-ID: <529098.c4644577590@nixpkgs.nixlore.dev>
In-Reply-To: <529098@nixpkgs.nixlore.dev>
References: <529098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529098#issuecomment-4644577590
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529098 --package froide-govplan --package netbox --package netboxPlugins.netbox-bgp --package netboxPlugins.netbox-custom-objects --package netboxPlugins.netbox-data-flows --package netboxPlugins.netbox-documents --package netboxPlugins.netbox-floorplan-plugin --package netboxPlugins.netbox-inventory --package netboxPlugins.netbox-lifecycle --package netboxPlugins.netbox-lists --package netboxPlugins.netbox-plugin-prometheus-sd --package netboxPlugins.netbox-reorder-rack --package netboxPlugins.netbox-routing --package netboxPlugins.netbox-secrets --package netboxPlugins.netbox-security --package python314Packages.netbox-bgp --package python314Packages.netbox-documents --package python314Packages.netbox-plugin-prometheus-sd --package python314Packages.netbox-reorder-rack --package python314Packages.netbox-routing`
Commit: [`117f8de2f2bf30f2a277b84326ce3780c507b214`](https://github.com/NixOS/nixpkgs/commit/117f8de2f2bf30f2a277b84326ce3780c507b214) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/117f8de2f2bf30f2a277b84326ce3780c507b214..pull/529098/head))
Merge: [`a8eac00d0c9c8fa8bd1de482de158baa1bbe4b0d`](https://github.com/NixOS/nixpkgs/commit/a8eac00d0c9c8fa8bd1de482de158baa1bbe4b0d)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27109238803

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529098-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zb89345pmsmxf2vac5g5cppdkbdasd0h-froide-govplan-0-unstable-2025-07-14 \
  /nix/store/x66khzfil4afibmm4k7c5knp04bm6sx2-froide-govplan-0-unstable-2025-07-14-dist
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 19 packages failed to build:

- netbox
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

  :white_check_mark: 1 package built:

- froide-govplan
