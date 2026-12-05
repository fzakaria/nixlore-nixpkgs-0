From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar-client: 3.8.2 -> 3.8.4
Date: Sat, 05 Dec 2026 10:41:49 +0000
Message-ID: <597881.patch.0579492b94fd@nixpkgs.nixlore.dev>
In-Reply-To: <597881@nixpkgs.nixlore.dev>
References: <597881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597881/commits/0579492b94fdf85744c2fbd3aafc93fb059f5a88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunar-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index acb281db9085..8345b61270a1 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "lunarclient";
-  version = "3.8.2";
+  version = "3.8.4";
 
   src = fetchurl {
-    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.8.2-ow.AppImage";
-    hash = "sha512-C3sYwSo0sij9p2WZnDB9JoH3ZmCTH1IJKasjtHXNfeDYjWyCKWIsq1oppRJ/0OJE9eOMyVAM7r0WJ8amncdR8Q==";
+    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.8.4-ow.AppImage";
+    hash = "sha512-x44sy/NyuWfL8/HAgY5D1u1BTuK12Yga6m76kJ7kz6z2C2oJPAJWsfRa0eZ0CCMBsl3jJl1Ly5gaUl28Y994KA==";
   };
 
   nativeBuildInputs = [ makeWrapper ];
