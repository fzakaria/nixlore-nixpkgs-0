From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.snowballstemmer: update homepage
Date: Sat, 06 Jun 2026 22:05:08 +0000
Message-ID: <528957.patch.41caaa56c36c@nixpkgs.nixlore.dev>
In-Reply-To: <528957@nixpkgs.nixlore.dev>
References: <528957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528957/commits/41caaa56c36c00b2b9001320e17d66e8cb9a54fc
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snowballstemmer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/snowballstemmer/default.nix b/pkgs/development/python-modules/snowballstemmer/default.nix
index 2717cbeaa8b6..e1c262b1bfdf 100644
--- a/pkgs/development/python-modules/snowballstemmer/default.nix
+++ b/pkgs/development/python-modules/snowballstemmer/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "16 stemmer algorithms (15 + Poerter English stemmer) generated from Snowball algorithms";
-    homepage = "http://sigal.saimon.org/en/latest/index.html";
+    homepage = "https://snowballstem.org/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
   };
