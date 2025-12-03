From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mediawiki: bump php version
Date: Wed, 03 Dec 2025 01:59:51 +0000
Message-ID: <467349.patch.f8130af6891f@nixpkgs.nixlore.dev>
In-Reply-To: <467349@nixpkgs.nixlore.dev>
References: <467349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467349/commits/f8130af6891f8b6bf5163a574d8decb564aee7d2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.mediawiki.org/wiki/Compatibility#phpPackage
---
 nixos/modules/services/web-apps/mediawiki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index 5fd4a5d059a6..dda8dbf97f75 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -257,7 +257,7 @@ in
 
       # https://www.mediawiki.org/wiki/Compatibility
       phpPackage = mkPackageOption pkgs "php" {
-        default = "php82";
+        default = "php83";
       };
 
       finalPackage = mkOption {
