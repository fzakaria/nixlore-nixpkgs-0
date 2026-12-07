From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lbdb: 0.57 -> 0.58
Date: Mon, 07 Dec 2026 01:08:45 +0000
Message-ID: <598537.patch.a8b06330d722@nixpkgs.nixlore.dev>
In-Reply-To: <598537@nixpkgs.nixlore.dev>
References: <598537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598537/commits/a8b06330d72238c296b8da518cd49a7d95d2ec19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lb/lbdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lb/lbdb/package.nix b/pkgs/by-name/lb/lbdb/package.nix
index 65d2356b2393..341770886c05 100644
--- a/pkgs/by-name/lb/lbdb/package.nix
+++ b/pkgs/by-name/lb/lbdb/package.nix
@@ -28,11 +28,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lbdb";
-  version = "0.57";
+  version = "0.58";
 
   src = fetchurl {
     url = "https://www.spinnaker.de/lbdb/download/lbdb-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-IS/i5A317T5Ulrxegh5LBoOmyVI7iIXn6HtjS8+SOog=";
+    sha256 = "sha256-zc25eQxql6aI1UwHCFf4lmye0MkE9FgDx4pgyF2LIVA=";
   };
 
   buildInputs = [
