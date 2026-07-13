From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasyprint: fix darwin tests
Date: Mon, 13 Jul 2026 20:10:09 +0000
Message-ID: <541551.c4962229694@nixpkgs.nixlore.dev>
In-Reply-To: <541551@nixpkgs.nixlore.dev>
References: <541551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541551#issuecomment-4962229694
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541551`
Commit: `eb1cd91dca03f20e6ccfa8281b6a48a90b79d1c9`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- inventree
- python313Packages.dnachisel
- python314Packages.dnachisel

  :white_check_mark: 17 packages built:

- adscan
- froide
- froide-govplan
- md2pdf
- python313Packages.django-weasyprint
- python313Packages.flametree
- python313Packages.md2pdf
- python313Packages.presenterm-export
- python313Packages.trytond
- python313Packages.weasyprint
- python314Packages.django-weasyprint
- python314Packages.flametree
- python314Packages.md2pdf
- python314Packages.presenterm-export
- trytond (python314Packages.trytond)
- python314Packages.weasyprint
- render50

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.dnachisel
- python314Packages.dnachisel

  :white_check_mark: 13 packages built:

- froide-govplan
- md2pdf
- python313Packages.django-weasyprint
- python313Packages.flametree
- python313Packages.md2pdf
- python313Packages.presenterm-export
- python313Packages.weasyprint
- python314Packages.django-weasyprint
- python314Packages.flametree
- python314Packages.md2pdf
- python314Packages.presenterm-export
- python314Packages.weasyprint
- render50

---

inventree
<pre>Updated reference field for 11 PurchaseOrder objects
No currency codes found in configuration file - skipping migration
.No currency codes found in configuration file - skipping migration
Updated 1 SalesOrder shipment dates
.
Created SalesOrderShipment for 5 SalesOrder instances
Updated reference field for 5 SalesOrder objects
No currency codes found in configuration file - skipping migration
.Found unit match: INCH -&gt; inch
Updated units for 3 parts
Converted units for 1 parts
No currency codes found in configuration file - skipping migration
.Updated units for 3 parts
No currency codes found in configuration file - skipping migration
.Updated units for 5 parts
No currency codes found in configuration file - skipping migration
.Found unit match: AMPERE -&gt; ampere
Updated units for 2 parameter templates
 - Converted 1 units
Updated 4 parameter values</pre>
