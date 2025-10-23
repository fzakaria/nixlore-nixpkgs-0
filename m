From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/grocy: update to PHP 8.3
Date: Thu, 23 Oct 2025 20:07:01 +0000
Message-ID: <455013.patch.e6f3fe45afee@nixpkgs.nixlore.dev>
In-Reply-To: <455013@nixpkgs.nixlore.dev>
References: <455013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455013/commits/e6f3fe45afeecf14166686cdb3421a7c42c1be25
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version currently in nixpkgs support 8.2 and 8.3
---
 nixos/modules/services/web-apps/grocy.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
index ce5be95ce6f3..b38f35903b68 100644
--- a/nixos/modules/services/web-apps/grocy.nix
+++ b/nixos/modules/services/web-apps/grocy.nix
@@ -149,9 +149,9 @@ in
       user = "grocy";
       group = "nginx";
 
-      # PHP 8.1 and 8.2 are the only version which are supported/tested by upstream:
-      # https://github.com/grocy/grocy/blob/v4.0.2/README.md#platform-support
-      phpPackage = pkgs.php82;
+      # PHP 8.2 and 8.3 are the only version which are supported/tested by upstream:
+      # https://github.com/grocy/grocy/blob/v4.5.0/README.md#platform-support
+      phpPackage = pkgs.php83;
 
       inherit (cfg.phpfpm) settings;
 
