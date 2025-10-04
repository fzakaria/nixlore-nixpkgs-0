From: "Nico Pulido-Mateo" <13149442+npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] typora: 1.10.8 -> 1.11.5
Date: Sat, 04 Oct 2025 21:54:35 +0000
Message-ID: <448649.patch.359ceb04b8e6@nixpkgs.nixlore.dev>
In-Reply-To: <448649@nixpkgs.nixlore.dev>
References: <448649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448649/commits/359ceb04b8e6f718bbb02a7ddcb717033b2019e5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52253dea447ce5f73d55f367b53b1fb4727c35a8)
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
