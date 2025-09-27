From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/nextcloud: Use php84 by default
Date: Sat, 27 Sep 2025 12:44:19 +0000
Message-ID: <446632.patch.f8d0f08acc0d@nixpkgs.nixlore.dev>
In-Reply-To: <446632@nixpkgs.nixlore.dev>
References: <446632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446632/commits/f8d0f08acc0dfbcceb3b0e4d24a4cfa7471b5716
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

php84 is supported by nextcloud31 and nextcloud32 and brings some additional performance improvements in nextcloud32.
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 2d223dbb1886..0f3ca3d084af 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -442,7 +442,7 @@ in
       ];
     };
     phpPackage = lib.mkPackageOption pkgs "php" {
-      default = [ "php83" ];
+      default = [ "php84" ];
       example = "php82";
     };
 
