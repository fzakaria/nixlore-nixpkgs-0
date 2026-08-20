From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_04/13]_yaziPlugins.git:_0-unstable-2026-08-12_=E2=86=92_?= =?utf-8?q?0-unstable-2026-08-19?=
Date: Thu, 20 Aug 2026 20:19:15 +0000
Message-ID: <554809.patch.2ba309b166db@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809/commits/2ba309b166db79ae78eb38c57fe8b4c8c50e5be7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/3f2b8822aa77f8699d70803ef1407ef7a2a77b0d...efa4d79da8ada35380ede5788d3f3b0ee9f70306
---
 pkgs/by-name/ya/yazi/plugins/git/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/git/default.nix b/pkgs/by-name/ya/yazi/plugins/git/default.nix
index 54785a47222d..94a113ea91fd 100644
--- a/pkgs/by-name/ya/yazi/plugins/git/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/git/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "git.yazi";
-  version = "0-unstable-2026-08-12";
+  version = "0-unstable-2026-08-19";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "3f2b8822aa77f8699d70803ef1407ef7a2a77b0d";
-    hash = "sha256-ixdQLt8DJZRqoK4GqwaytxSrLGc+B5L+ILBs7eG6kLY=";
+    rev = "efa4d79da8ada35380ede5788d3f3b0ee9f70306";
+    hash = "sha256-uRjuzA58DtxKW8kpTpe0pM54cAnyu5zQoPxJUeiSKL0=";
   };
 
   meta = {
