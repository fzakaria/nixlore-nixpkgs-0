From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pragtical: 3.11.2 -> 3.12.5
Date: Sun, 14 Jun 2026 22:28:47 +0000
Message-ID: <531803.patch.2856676ebf2b@nixpkgs.nixlore.dev>
In-Reply-To: <531803@nixpkgs.nixlore.dev>
References: <531803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531803/commits/2856676ebf2bb0ae60b5f58e02a8dead7b58454b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pragtical/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pragtical/package.nix b/pkgs/by-name/pr/pragtical/package.nix
index 076d89f39b3b..edc90092d441 100644
--- a/pkgs/by-name/pr/pragtical/package.nix
+++ b/pkgs/by-name/pr/pragtical/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pragtical";
-  version = "3.11.2";
+  version = "3.12.5";
   pluginManagerRev = "v1.5.2";
   linenoiseRev = "e78e236c8d85c078fdd9fc4e1f08716058aa1a42";
 
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       find subprojects -type d -name .git -prune -execdir rm -r {} +
     '';
 
-    hash = "sha256-OkvtPH8XiF3nkZ66PnKm+++NWWDK1ypGmjiZYGOiIe8=";
+    hash = "sha256-mS263QRJbXQpxtsHxgfvnmRh8TbRr8UPa+PtZWSlKiA=";
   };
 
   strictDeps = true;
