From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing-small: 10.0-2026-08-14 -> 10.0-2026-09-06
Date: Fri, 31 Jul 2026 15:25:00 +0000
Message-ID: <547797.patch.d50d74cf4395@nixpkgs.nixlore.dev>
In-Reply-To: <547797@nixpkgs.nixlore.dev>
References: <547797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547797/commits/d50d74cf43957831d16760ab8437734cbe5ea86e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index db1f6ce16c9f..f9624fc2a7f6 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,23 +25,23 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-08-14";
+      version = "10.0-2026-09-06";
       src = {
-        rev = "29b1e0f34f2fefcaebe6f53103390e6a79f0646f";
-        sha256 = "12hnm0kwxf1m6z0xflh75swkfbwvykkasmv3a2n0bhqgl9snafbp";
+        rev = "17d01cb65d379cd14a16c8ca141ab1d857c562a5";
+        sha256 = "0jcx9n3bxmkild56y10zx7lcdbipfjaprsbnggxjwdyyaqf46xys";
       };
     };
     libVersion = {
-      version = "10.0-2026-08-14";
+      version = "10.0-2026-09-06";
       libSources = {
-        symbols.rev = "94d8f4635e3ce67695aae0ee16d983d32346feaf";
-        symbols.sha256 = "12w7qbqm9wk6b7d8ljdd46afskkqc2aanh8fyf36frwqy1mjfx87";
-        templates.rev = "cafa8b3ef4735f830212299da26629e9bcd62c02";
+        symbols.rev = "a496b9e6752ef1a44e3711409f39d080d74519a0";
+        symbols.sha256 = "0ynmi6qg5cac37vn0q986vh2a560ab8vb24yg7bfbkyj8b5xk353";
+        templates.rev = "46d7ee8fe0c19837672c33c3747c2fe87eaae853";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "a2d01395d25f14158f2ca0b17adcc8fcb45fe443";
-        footprints.sha256 = "0jr9q1yrlxbb796wrsrnlplb2a05k3z0g1m1dn3c87cf9ffmlaz0";
-        packages3d.rev = "67538dca1b8583dec9bd2a45d4eeced6fa287923";
-        packages3d.sha256 = "1gqqi91g1yynfgmxl5l34g1rg3gjksl54xd1zsgp4kvyi5w50b3r";
+        footprints.rev = "e0779daea58396261bd88a84b2b126eff8b90794";
+        footprints.sha256 = "11hhdk8g7hsm50817x7204lzm1qpjpfjr82gyrnhdshnnzd0hbf7";
+        packages3d.rev = "125f0268659a530ec6b78fec645f86228f09aae7";
+        packages3d.sha256 = "1mkcf6yn64pqjk51srnv5cidcji0hrx8nfh0q5zyc4ca7p7984li";
       };
     };
   };
