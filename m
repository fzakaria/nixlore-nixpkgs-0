From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/grav: use PHP 8.3
Date: Tue, 02 Sep 2025 18:42:13 +0000
Message-ID: <439676.patch.1dee443af526@nixpkgs.nixlore.dev>
In-Reply-To: <439676@nixpkgs.nixlore.dev>
References: <439676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439676/commits/1dee443af52679ae38765c758ed20c10173d639f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stable version of Grav is not compatible with later versions of
PHP.

(cherry picked from commit 22617bd181184e8cd0d4c4bccab441976178a893)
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
