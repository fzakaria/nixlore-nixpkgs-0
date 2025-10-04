From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] rman: make license more specific
Date: Sat, 04 Oct 2025 14:58:20 +0000
Message-ID: <448555.patch.0678bd6308f8@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/0678bd6308f8c4014a5c61ea5c74c8258d5ec3bb
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rman/package.nix b/pkgs/by-name/rm/rman/package.nix
index 4fbaded2596a..794afd971082 100644
--- a/pkgs/by-name/rm/rman/package.nix
+++ b/pkgs/by-name/rm/rman/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Parse formatted man pages and man page source from most flavors of UNIX and converts them to HTML, ASCII, TkMan, DocBook, and other formats";
-    license = "artistic";
+    license = lib.licenses.artistic1;
     platforms = lib.platforms.all;
     mainProgram = "rman";
   };
