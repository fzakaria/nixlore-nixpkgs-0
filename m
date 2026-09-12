From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.strawberry-graphql: 0.319.0 -> 0.324.0
Date: Sat, 12 Sep 2026 17:08:13 +0000
Message-ID: <541316.c5647397447@nixpkgs.nixlore.dev>
In-Reply-To: <541316@nixpkgs.nixlore.dev>
References: <541316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541316#issuecomment-5647397447
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 2f788abe393b6639416941926d53e106915f269d → 4bd2f6371da2890f99cc9319fd34eb283c382141

Expand this for a reproducible command.
```sh
npb --base 2f788abe393b6639416941926d53e106915f269d --head 89907960aa974d3eac7f2c64d8f3e84110d52b75 --patch 89907960aa974d3eac7f2c64d8f3e84110d52b75...4bd2f6371da2890f99cc9319fd34eb283c382141 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ❌ · 2 packages
- `python313Packages.strawberry-graphql-django`
- `python314Packages.strawberry-graphql-django`

✅ → 🚫 · 24 packages (22 unique)
- `netbox.tests.netbox` = `netbox_4_6.tests.netbox`
- `netboxPlugins.netbox-attachments`
- `netboxPlugins.netbox-bgp`
- `netboxPlugins.netbox-config-backup`
- `netboxPlugins.netbox-contract`
- `netboxPlugins.netbox-custom-objects`
- `netboxPlugins.netbox-data-flows`
- `netboxPlugins.netbox-documents`
- `netboxPlugins.netbox-floorplan-plugin`
- `netboxPlugins.netbox-interface-synchronization`
- `netboxPlugins.netbox-inventory`
- `netboxPlugins.netbox-lifecycle`
- `netboxPlugins.netbox-lists`
- `netboxPlugins.netbox-napalm-plugin`
- `netboxPlugins.netbox-plugin-prometheus-sd`
- `netboxPlugins.netbox-qrcode`
- `netboxPlugins.netbox-reorder-rack`
- `netboxPlugins.netbox-routing`
- `netboxPlugins.netbox-secrets`
- `netboxPlugins.netbox-security`
- `netboxPlugins.netbox-topology-views`
- `netbox` = `netbox_4_6`

✅ → ✅ · 2 packages
- `python313Packages.strawberry-graphql`
- `python314Packages.strawberry-graphql`

❌ → 🚫 · 2 packages (1 unique)
- `netbox.tests.satisfiesBaseRequirements` = `netbox_4_6.tests.satisfiesBaseRequirements`

### `aarch64-linux`

✅ → ❌ · 2 packages
- `python313Packages.strawberry-graphql-django`
- `python314Packages.strawberry-graphql-django`

✅ → 🚫 · 24 packages (22 unique)
- `netbox.tests.netbox` = `netbox_4_6.tests.netbox`
- `netboxPlugins.netbox-attachments`
- `netboxPlugins.netbox-bgp`
- `netboxPlugins.netbox-config-backup`
- `netboxPlugins.netbox-contract`
- `netboxPlugins.netbox-custom-objects`
- `netboxPlugins.netbox-data-flows`
- `netboxPlugins.netbox-documents`
- `netboxPlugins.netbox-floorplan-plugin`
- `netboxPlugins.netbox-interface-synchronization`
- `netboxPlugins.netbox-inventory`
- `netboxPlugins.netbox-lifecycle`
- `netboxPlugins.netbox-lists`
- `netboxPlugins.netbox-napalm-plugin`
- `netboxPlugins.netbox-plugin-prometheus-sd`
- `netboxPlugins.netbox-qrcode`
- `netboxPlugins.netbox-reorder-rack`
- `netboxPlugins.netbox-routing`
- `netboxPlugins.netbox-secrets`
- `netboxPlugins.netbox-security`
- `netboxPlugins.netbox-topology-views`
- `netbox` = `netbox_4_6`

✅ → ✅ · 2 packages
- `python313Packages.strawberry-graphql`
- `python314Packages.strawberry-graphql`

❌ → 🚫 · 2 packages (1 unique)
- `netbox.tests.satisfiesBaseRequirements` = `netbox_4_6.tests.satisfiesBaseRequirements`

### `aarch64-darwin`

✅ → ❌ · 2 packages
- `python313Packages.strawberry-graphql-django`
- `python314Packages.strawberry-graphql-django`

✅ → 🚫 · 15 packages (14 unique)
- `netboxPlugins.netbox-bgp`
- `netboxPlugins.netbox-custom-objects`
- `netboxPlugins.netbox-data-flows`
- `netboxPlugins.netbox-documents`
- `netboxPlugins.netbox-floorplan-plugin`
- `netboxPlugins.netbox-inventory`
- `netboxPlugins.netbox-lifecycle`
- `netboxPlugins.netbox-lists`
- `netboxPlugins.netbox-plugin-prometheus-sd`
- `netboxPlugins.netbox-reorder-rack`
- `netboxPlugins.netbox-routing`
- `netboxPlugins.netbox-secrets`
- `netboxPlugins.netbox-security`
- `netbox` = `netbox_4_6`

✅ → ✅ · 2 packages
- `python313Packages.strawberry-graphql`
- `python314Packages.strawberry-graphql`

❌ → 🚫 · 2 packages (1 unique)
- `netbox.tests.satisfiesBaseRequirements` = `netbox_4_6.tests.satisfiesBaseRequirements`
