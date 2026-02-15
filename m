From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua51Packages.image-nvim: 1.4.0 -> 1.5.0
Date: Sun, 15 Feb 2026 07:50:50 +0000
Message-ID: <490597.patch.5286d4d91d25@nixpkgs.nixlore.dev>
In-Reply-To: <490597@nixpkgs.nixlore.dev>
References: <490597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490597/commits/5286d4d91d253514036e022cdf2463ec82a0aa7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/image-nvim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/image-nvim/default.nix b/pkgs/development/lua-modules/image-nvim/default.nix
index 4f5b0839cef1..2a2ba5b746cb 100644
--- a/pkgs/development/lua-modules/image-nvim/default.nix
+++ b/pkgs/development/lua-modules/image-nvim/default.nix
@@ -8,7 +8,7 @@
 }:
 buildLuarocksPackage rec {
   pname = "image.nvim";
-  version = "1.4.0";
+  version = "1.5.0";
 
   disabled = luaOlder "5.1";
   knownRockspec = "image.nvim-scm-1.rockspec";
@@ -18,7 +18,7 @@ buildLuarocksPackage rec {
     owner = "3rd";
     repo = "image.nvim";
     tag = "v${version}";
-    hash = "sha256-EaDeY8aP41xHTw5epqYjaBqPYs6Z2DABzSaVOnG6D6I=";
+    hash = "sha256-ihd7MEAP+v4FV3vb3c7l+VUd9PNcmNevnL9MjLrE+Sg=";
   };
 
   propagatedBuildInputs = [
