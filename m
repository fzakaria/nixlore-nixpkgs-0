From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] boolstuff: be more specific with license
Date: Sat, 04 Oct 2025 14:58:50 +0000
Message-ID: <448555.patch.c47baecb06d6@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/c47baecb06d6fdb9e2a0c664033390b6727bf989
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boolstuff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boolstuff/package.nix b/pkgs/by-name/bo/boolstuff/package.nix
index 1f8495be5519..5309d6f079b5 100644
--- a/pkgs/by-name/bo/boolstuff/package.nix
+++ b/pkgs/by-name/bo/boolstuff/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Library for operations on boolean expression binary trees";
     homepage = "http://perso.b2b2c.ca/~sarrazip/dev/boolstuff.html";
-    license = "GPL";
+    license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.marcweber ];
     mainProgram = "booldnf";
     platforms = lib.platforms.all;
