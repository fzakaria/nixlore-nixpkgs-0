From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Change description.
Date: Mon, 08 Dec 2025 06:01:16 +0000
Message-ID: <468885.patch.7a4d2af9c20b@nixpkgs.nixlore.dev>
In-Reply-To: <468885@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885/commits/7a4d2af9c20b531c4a9d684ab465b80268bcd074
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
index 8127deb28b37..69d1faca6cac 100644
--- a/pkgs/by-name/co/commandbox/package.nix
+++ b/pkgs/by-name/co/commandbox/package.nix
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta =  {
-    description = "CommandBox CFML CLI, package manager, and embedded CFML server";
+    description = "CFML CLI, package manager, and embedded CFML server";
     homepage    = "https://www.ortussolutions.com/products/commandbox";
     license     = lib.licenses.asl20;
     platforms   = lib.platforms.linux;
