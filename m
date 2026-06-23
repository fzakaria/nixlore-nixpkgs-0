From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.statistics: drop obsolete override
Date: Tue, 23 Jun 2026 21:46:01 +0000
Message-ID: <534748.patch.8b99224c3e88@nixpkgs.nixlore.dev>
In-Reply-To: <534748@nixpkgs.nixlore.dev>
References: <534748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534748/commits/8b99224c3e8882ad595fc153085145b865d44654
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 98e13522ac12..db39614ecd5e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2127,10 +2127,6 @@ with haskellLib;
   # 2026-06-10: pin validation to < 1.2 due to breaking API changes affecting geojson
   validation = super.validation_1_1_5;
 
-  # 2026-06-22: allow doctest >= 0.25
-  # https://github.com/haskell/statistics/issues/232
-  statistics = doJailbreak super.statistics;
-
   # too strict bounds on extra < 1.8
   # https://github.com/georgefst/svgone/pull/3
   svgone = doJailbreak super.svgone;
