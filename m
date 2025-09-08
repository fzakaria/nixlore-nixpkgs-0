From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tinycdb: remove with lib
Date: Mon, 08 Sep 2025 11:47:54 +0000
Message-ID: <441186.patch.ac07f6aa8e8f@nixpkgs.nixlore.dev>
In-Reply-To: <441186@nixpkgs.nixlore.dev>
References: <441186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441186/commits/ac07f6aa8e8f3844bcde16d395682c6e4432a016
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinycdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinycdb/package.nix b/pkgs/by-name/ti/tinycdb/package.nix
index 415960152764..703fdd45597e 100644
--- a/pkgs/by-name/ti/tinycdb/package.nix
+++ b/pkgs/by-name/ti/tinycdb/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Rp3i1EW/VIgPZS9LbclcfN9vVQLDVSSkWyEi1w1H68I=";
   };
 
-  meta = with lib; {
+  meta = {
 
     description = "Utility to manipulate constant databases (cdb)";
     mainProgram = "cdb";
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
     homepage = "https://www.corpit.ru/mjt/tinycdb.html";
-    license = licenses.publicDomain;
-    platforms = platforms.linux;
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.linux;
   };
 })
