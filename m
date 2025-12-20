From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] norwester-font: fix src and homepage 404
Date: Sat, 20 Dec 2025 16:32:37 +0000
Message-ID: <472744.patch.cac51c361a2d@nixpkgs.nixlore.dev>
In-Reply-To: <472744@nixpkgs.nixlore.dev>
References: <472744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472744/commits/cac51c361a2db3cfc9737f8c366720937209572b
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/norwester-font/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/norwester-font/package.nix b/pkgs/by-name/no/norwester-font/package.nix
index fb8ef1ab1e73..53a7579374b5 100644
--- a/pkgs/by-name/no/norwester-font/package.nix
+++ b/pkgs/by-name/no/norwester-font/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "1.2";
 
   src = fetchzip {
-    url = "http://jamiewilson.io/norwester/assets/norwester.zip";
+    url = "https://jamiewilson.github.io/norwester/assets/norwester.zip";
     stripRoot = false;
     hash = "sha256-Ak/nobrQE/XYGWs/IhlZlTp74ff+s4adUR6Sht5Yf8g=";
   };
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "http://jamiewilson.io/norwester";
+    homepage = "https://jamiewilson.github.io/norwester/";
     description = "Condensed geometric sans serif by Jamie Wilson";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
