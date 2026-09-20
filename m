From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] colormake: fix homepage
Date: Sun, 20 Sep 2026 03:09:42 +0000
Message-ID: <565116.patch.fa3701c07be5@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/fa3701c07be535de60a72299c68fbe3cac28b015
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colormake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/colormake/package.nix b/pkgs/by-name/co/colormake/package.nix
index 2a352f0cad87..956426095036 100644
--- a/pkgs/by-name/co/colormake/package.nix
+++ b/pkgs/by-name/co/colormake/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Simple wrapper around make to colorize the output";
-    homepage = "https://bre.klaki.net/programs/colormake/";
+    homepage = "https://github.com/pagekite/Colormake";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
   };
