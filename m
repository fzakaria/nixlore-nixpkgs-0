From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tpm-tools: remove with lib
Date: Tue, 02 Sep 2025 04:51:02 +0000
Message-ID: <439418.patch.7fe40d5d5f58@nixpkgs.nixlore.dev>
In-Reply-To: <439418@nixpkgs.nixlore.dev>
References: <439418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439418/commits/7fe40d5d5f588cd6344881db9feddb16a82df01a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm-tools/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tp/tpm-tools/package.nix b/pkgs/by-name/tp/tpm-tools/package.nix
index d6ee0a09135d..4fa309f49244 100644
--- a/pkgs/by-name/tp/tpm-tools/package.nix
+++ b/pkgs/by-name/tp/tpm-tools/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     opencryptoki
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Management tools for TPM hardware";
     longDescription = ''
       tpm-tools is an open-source package designed to enable user and
@@ -45,8 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
       Module (TPM), similar to a smart card environment.
     '';
     homepage = "https://sourceforge.net/projects/trousers/files/tpm-tools/";
-    license = licenses.cpl10;
-    maintainers = [ maintainers.ak ];
-    platforms = platforms.unix;
+    license = lib.licenses.cpl10;
+    maintainers = [ lib.maintainers.ak ];
+    platforms = lib.platforms.unix;
   };
 })
