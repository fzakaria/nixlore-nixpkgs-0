From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minetest-mapserver: 4.10.0 -> 4.15.0
Date: Mon, 26 Oct 2026 23:44:13 +0000
Message-ID: <579440.patch.517f2dd47f90@nixpkgs.nixlore.dev>
In-Reply-To: <579440@nixpkgs.nixlore.dev>
References: <579440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579440/commits/517f2dd47f90ec136ed37690c3ad700525d132fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minetest-mapserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minetest-mapserver/package.nix b/pkgs/by-name/mi/minetest-mapserver/package.nix
index 7586e1ae0f8b..abac0be58f77 100644
--- a/pkgs/by-name/mi/minetest-mapserver/package.nix
+++ b/pkgs/by-name/mi/minetest-mapserver/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "minetest-mapserver";
-  version = "4.10.0";
+  version = "4.15.0";
 
   src = fetchFromGitHub {
     owner = "minetest-mapserver";
     repo = "mapserver";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PlujCCZH+Gm9OgK/kqKvqnLv7sgHED4rP6/tmx6IFBI=";
+    hash = "sha256-jB0LeSh3IpmjOpaWDyqj1zFFDEkfAGlcOTGLrjzUNcg=";
   };
 
-  vendorHash = "sha256-ncb0WOLby2j6+SeyVJ31szxVLDyucRjqN7vwMqitoHQ=";
+  vendorHash = "sha256-ACOGlzc+dRQkKQClWcySDfiv8K5CzI7JQLXk7mDPgfE=";
 
   meta = {
     description = "Realtime mapserver for minetest";
