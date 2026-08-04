From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] unicode-character-database: update license
Date: Tue, 04 Aug 2026 13:10:16 +0000
Message-ID: <549138.patch.1a1edeb55577@nixpkgs.nixlore.dev>
In-Reply-To: <549138@nixpkgs.nixlore.dev>
References: <549138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549138/commits/1a1edeb555775ed06e5b1a7f4c6bd38362227328
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-character-database/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unicode-character-database/package.nix b/pkgs/by-name/un/unicode-character-database/package.nix
index a4e2fe9eef8b..c44ad3ab04de 100644
--- a/pkgs/by-name/un/unicode-character-database/package.nix
+++ b/pkgs/by-name/un/unicode-character-database/package.nix
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Unicode Character Database";
     homepage = "https://www.unicode.org/";
-    license = lib.licenses.unicode-dfs-2016;
+    license = lib.licenses.unicode-30;
     platforms = lib.platforms.all;
   };
 }
