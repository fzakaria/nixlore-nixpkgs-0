From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmeshb: 7.80 -> 8.02
Date: Thu, 02 Jul 2026 14:57:55 +0000
Message-ID: <537834.patch.bbae665efe18@nixpkgs.nixlore.dev>
In-Reply-To: <537834@nixpkgs.nixlore.dev>
References: <537834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537834/commits/bbae665efe183342d874516bc4c71ff5ccd7bda2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmeshb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmeshb/package.nix b/pkgs/by-name/li/libmeshb/package.nix
index c69f5c285db1..9eedbd7bcb4d 100644
--- a/pkgs/by-name/li/libmeshb/package.nix
+++ b/pkgs/by-name/li/libmeshb/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmeshb";
-  version = "7.80";
+  version = "8.02";
 
   src = fetchFromGitHub {
     owner = "LoicMarechal";
     repo = "libMeshb";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nkQ7Lq0rUCbqaWq6GkHejDqWFa21/pGBLZg93LSVvjc=";
+    hash = "sha256-LdnjdamWzm/iihnBwjbUBMwLXNhtM+LRsTUEX4GYkgk=";
   };
 
   strictDeps = true;
