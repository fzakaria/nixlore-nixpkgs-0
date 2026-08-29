From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.enummapset: add ilkecan to maintainers
Date: Sat, 29 Aug 2026 00:41:03 +0000
Message-ID: <557565.patch.11e0f4c67851@nixpkgs.nixlore.dev>
In-Reply-To: <557565@nixpkgs.nixlore.dev>
References: <557565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557565/commits/11e0f4c67851ae65388d1fb594705dff10ab2f77
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix           | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 9dbd3029bd11..428ba754b74c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -225,6 +225,8 @@ package-maintainers:
     - located-base
   iblech:
     - Agda
+  ilkecan:
+    - enummapset
   jb55:
     # - bson-lens
     - cased
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ef4aa6440414..4e7c3fc2cfb2 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -223971,6 +223971,7 @@ self: {
       ];
       description = "IntMap and IntSet with Enum keys/elements";
       license = lib.licenses.bsd3;
+      maintainers = [ lib.maintainers.ilkecan ];
     }
   ) { };
 
