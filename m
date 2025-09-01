From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/grav: use PHP 8.3
Date: Mon, 01 Sep 2025 20:45:46 +0000
Message-ID: <439321.patch.388623b1a697@nixpkgs.nixlore.dev>
In-Reply-To: <439321@nixpkgs.nixlore.dev>
References: <439321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439321/commits/388623b1a697832b6c9fecc07f7fd147e669defe
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stable version of Grav is not compatible with later versions of
PHP.
---
 nixos/modules/services/web-apps/grav.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
index ea2c8ed46271..3874f6452106 100644
--- a/nixos/modules/services/web-apps/grav.nix
+++ b/nixos/modules/services/web-apps/grav.nix
@@ -69,7 +69,7 @@ in
       '';
     };
 
-    phpPackage = mkPackageOption pkgs "php" { };
+    phpPackage = mkPackageOption pkgs "php83" { };
 
     maxUploadSize = mkOption {
       type = types.str;
