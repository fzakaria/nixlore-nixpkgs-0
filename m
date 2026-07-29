From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-artwork.wallpapers: fix incorrect pname
Date: Wed, 29 Jul 2026 09:20:52 +0000
Message-ID: <547023.patch.6bd9ec337cdb@nixpkgs.nixlore.dev>
In-Reply-To: <547023@nixpkgs.nixlore.dev>
References: <547023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547023/commits/6bd9ec337cdb5a3dba318a1e16917f0c9f4e9ae9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simple-dark-gray-bottom incorrectly used the pname of simple-dark-gray

(cherry picked from commit aaee0af229c4c7c5b617e954dcf1df7cba84c478)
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
