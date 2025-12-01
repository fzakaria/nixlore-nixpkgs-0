From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: build with upgrade scripts
Date: Mon, 01 Dec 2025 11:32:03 +0000
Message-ID: <466634.r3524512142@nixpkgs.nixlore.dev>
In-Reply-To: <466634@nixpkgs.nixlore.dev>
References: <466634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466634#pullrequestreview-3524512142
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Dec 01 10:32:41 hera psql[46141]: psql:/nix/store/q23glk37x13lc0912w6783jsmbrr39a1-dawarich-postgres-setup.sql:2: NOTICE:  Updating extension postgis 3.5.3
Dec 01 10:32:42 hera psql[46141]:                              postgis_extensions_upgrade
Dec 01 10:32:42 hera psql[46141]: ------------------------------------------------------------------------------------
Dec 01 10:32:42 hera psql[46141]:  Upgrade to version 3.6.1 completed, run SELECT postgis_full_version(); for details
```
Seems to have worked! Thank you so much

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466634 --additional-package postgresqlPackages.postgis.tests`
Commit: `ade59e6aa395cd2dc95a49f7e02d0d2cb910e219`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresqlPackages.postgis.tests.extension
- python312Packages.froide
- python312Packages.froide.dist
- umap
- umap.dist

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
