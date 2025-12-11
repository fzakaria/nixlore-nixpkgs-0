From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mediawiki: bump php version
Date: Thu, 11 Dec 2025 01:56:39 +0000
Message-ID: <469784.patch.054c8b4e4766@nixpkgs.nixlore.dev>
In-Reply-To: <469784@nixpkgs.nixlore.dev>
References: <469784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469784/commits/054c8b4e4766425b0bbe37e637baee3ff6ffe23c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.mediawiki.org/wiki/Compatibility#phpPackage

(cherry picked from commit f8130af6891f8b6bf5163a574d8decb564aee7d2)
---
 nixos/modules/services/web-apps/mediawiki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index 930b58daf2df..bd9851e57320 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -257,7 +257,7 @@ in
 
       # https://www.mediawiki.org/wiki/Compatibility
       phpPackage = mkPackageOption pkgs "php" {
-        default = "php82";
+        default = "php83";
       };
 
       finalPackage = mkOption {
