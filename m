From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] luaPackages.image-nvim: adopt on maintainer request
Date: Wed, 28 Jan 2026 14:02:57 +0000
Message-ID: <484742.patch.83987d8e82c1@nixpkgs.nixlore.dev>
In-Reply-To: <484742@nixpkgs.nixlore.dev>
References: <484742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484742/commits/83987d8e82c1bbd4d628cb48b365adc830924ffd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/image-nvim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/image-nvim/default.nix b/pkgs/development/lua-modules/image-nvim/default.nix
index bd7abb627618..4f5b0839cef1 100644
--- a/pkgs/development/lua-modules/image-nvim/default.nix
+++ b/pkgs/development/lua-modules/image-nvim/default.nix
@@ -29,7 +29,7 @@ buildLuarocksPackage rec {
   meta = {
     homepage = "https://github.com/3rd/image.nvim";
     description = "🖼️ Bringing images to Neovim.";
-    maintainers = with lib.maintainers; [ teto ];
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
     license.fullName = "MIT";
   };
 }
