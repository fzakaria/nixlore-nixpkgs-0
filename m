From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atop: 2.12.1 -> 2.13.0
Date: Wed, 29 Jul 2026 08:48:23 +0000
Message-ID: <547014.patch.db6568dfd814@nixpkgs.nixlore.dev>
In-Reply-To: <547014@nixpkgs.nixlore.dev>
References: <547014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547014/commits/db6568dfd8141963f46d8e125eade0c8fa256133
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atop/package.nix b/pkgs/by-name/at/atop/package.nix
index 0463c91245ea..f5dcfc82c50b 100644
--- a/pkgs/by-name/at/atop/package.nix
+++ b/pkgs/by-name/at/atop/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atop";
-  version = "2.12.1";
+  version = "2.13.0";
 
   src = fetchurl {
     url = "https://www.atoptool.nl/download/atop-${finalAttrs.version}.tar.gz";
-    hash = "sha256-T9vmfF36+JQFY54YWZ9OrneXgHP/pU88eMNoq1S9EvY=";
+    hash = "sha256-6hgvhMn1LKki5a9PF9/5f/QkQApPL5I5Mxemr2bmqHQ=";
   };
 
   nativeBuildInputs = [
