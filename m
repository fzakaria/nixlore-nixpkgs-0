From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/nextcloud: don't reference php82
Date: Sun, 18 Oct 2026 21:40:46 +0000
Message-ID: <575757.patch.349c6d513d99@nixpkgs.nixlore.dev>
In-Reply-To: <575757@nixpkgs.nixlore.dev>
References: <575757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575757/commits/349c6d513d991ce0ee2ff8cd225ca696325b98bc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 81384a9b1b13..8b6aed3d5f63 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -477,7 +477,7 @@ in
     };
     phpPackage = lib.mkPackageOption pkgs "php" {
       default = [ "php84" ];
-      example = "php82";
+      example = "php85";
     };
 
     finalPackage = lib.mkOption {
