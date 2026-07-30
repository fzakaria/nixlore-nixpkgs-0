From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nixos-artwork.wallpapers: fix incorrect pname
Date: Thu, 30 Jul 2026 22:39:34 +0000
Message-ID: <547573.patch.aaee0af229c4@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/aaee0af229c4c7c5b617e954dcf1df7cba84c478
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simple-dark-gray-bottom incorrectly used the pname of simple-dark-gray
---
 pkgs/data/misc/nixos-artwork/wallpapers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
index 776b2f5ec02a..800f34163887 100644
--- a/pkgs/data/misc/nixos-artwork/wallpapers.nix
+++ b/pkgs/data/misc/nixos-artwork/wallpapers.nix
@@ -403,7 +403,7 @@ rec {
   };
 
   simple-dark-gray-bottom = mkNixBackground {
-    pname = "simple-dark-gray";
+    pname = "simple-dark-gray-bottom";
     version = "2018-08-28";
     description = "Simple dark gray background for NixOS, specifically bootloaders and graphical login";
     src = fetchurl {
