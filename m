From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua51Packages.image-nvim: 1.5.0 -> 1.5.1
Date: Sun, 22 Feb 2026 16:50:11 +0000
Message-ID: <493081.patch.2305212df050@nixpkgs.nixlore.dev>
In-Reply-To: <493081@nixpkgs.nixlore.dev>
References: <493081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493081/commits/2305212df0508ad3a93fdf63890824e367c762ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/image-nvim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/image-nvim/default.nix b/pkgs/development/lua-modules/image-nvim/default.nix
index 2a2ba5b746cb..b4dee69fee8b 100644
--- a/pkgs/development/lua-modules/image-nvim/default.nix
+++ b/pkgs/development/lua-modules/image-nvim/default.nix
@@ -8,7 +8,7 @@
 }:
 buildLuarocksPackage rec {
   pname = "image.nvim";
-  version = "1.5.0";
+  version = "1.5.1";
 
   disabled = luaOlder "5.1";
   knownRockspec = "image.nvim-scm-1.rockspec";
@@ -18,7 +18,7 @@ buildLuarocksPackage rec {
     owner = "3rd";
     repo = "image.nvim";
     tag = "v${version}";
-    hash = "sha256-ihd7MEAP+v4FV3vb3c7l+VUd9PNcmNevnL9MjLrE+Sg=";
+    hash = "sha256-brDtVYD3O+7N2RdQPIx2+6P+faXafoJDUITy0z0cIuA=";
   };
 
   propagatedBuildInputs = [
