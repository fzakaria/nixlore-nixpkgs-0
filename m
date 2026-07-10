From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: expose rustPackages
Date: Fri, 10 Jul 2026 14:45:51 +0000
Message-ID: <540382.patch.1c979151db28@nixpkgs.nixlore.dev>
In-Reply-To: <540382@nixpkgs.nixlore.dev>
References: <540382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540382/commits/1c979151db287c14ff2454b63e7afc45360a5ecc
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I typoed last time, the more useful one is rustPackages, but let's expose both
---
 pkgs/by-name/m1/m1n1/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index f33b78f9ac64..e3aade13e7a4 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    inherit rustPlatform;
+    inherit rustPlatform rustPackages;
   };
 
   meta = {
