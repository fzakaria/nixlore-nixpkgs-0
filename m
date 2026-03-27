From: "neovim-btw" <npilosov84@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/lu/luxtorpeda/package.nix
Date: Fri, 27 Mar 2026 23:34:37 +0000
Message-ID: <504250.patch.3eb9e43f6711@nixpkgs.nixlore.dev>
In-Reply-To: <504250@nixpkgs.nixlore.dev>
References: <504250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504250/commits/3eb9e43f6711b0e54d2f50e9f5ec8f2c626fb7f4
X-GitHub-Login: neovim-btw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/lu/luxtorpeda/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/luxtorpeda/package.nix b/pkgs/by-name/lu/luxtorpeda/package.nix
index c9ee503636e5..7ac66f3f606b 100644
--- a/pkgs/by-name/lu/luxtorpeda/package.nix
+++ b/pkgs/by-name/lu/luxtorpeda/package.nix
@@ -90,7 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Steam Play compatibility tool to run games using native Linux engines (for use with programs.steam.extraCompatPackages)";
-    homepage = "https://github.com/luxtorpeda-dev/luxtorpeda";
+    homepage = "https://luxtorpeda.org";
+    downloadPage = "https://codeberg.org/luxtorpeda/luxtorpeda";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ neovim-btw ];
     platforms = [ "x86_64-linux" ];
