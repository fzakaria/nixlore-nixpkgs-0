From: "Nico Pulido-Mateo" <13149442+npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: 1.10.8 -> 1.11.5
Date: Wed, 27 Aug 2025 20:38:28 +0000
Message-ID: <437664.patch.52253dea447c@nixpkgs.nixlore.dev>
In-Reply-To: <437664@nixpkgs.nixlore.dev>
References: <437664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437664/commits/52253dea447ce5f73d55f367b53b1fb4727c35a8
X-GitHub-Login: npulidomateo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typora/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index b09e6039f341..9cf0bde5ae6c 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -22,13 +22,13 @@
 
 let
   pname = "typora";
-  version = "1.10.8";
+  version = "1.11.5";
   src = fetchurl {
     urls = [
       "https://download.typora.io/linux/typora_${version}_amd64.deb"
       "https://downloads.typoraio.cn/linux/typora_${version}_amd64.deb"
     ];
-    hash = "sha256-7auxTtdVafvM2fIpQVvEey1Q6eLVG3mLdjdZXcqSE/Q=";
+    hash = "sha256-CpUF8pRLzR3RzFD85Cobbmo3BInaeCee0NWKsmelPGs=";
   };
 
   typoraBase = stdenv.mkDerivation {
@@ -133,7 +133,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "Markdown editor, a markdown reader";
+    description = "A minimal Markdown editor and reader.";
     homepage = "https://typora.io/";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ npulidomateo ];
