From: "Joshua Smith" <smolsheep@opensuse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hugin: 2025.0.1 -> 2026.0.0
Date: Fri, 04 Dec 2026 07:36:02 +0000
Message-ID: <597383.patch.7512b8aea762@nixpkgs.nixlore.dev>
In-Reply-To: <597383@nixpkgs.nixlore.dev>
References: <597383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597383/commits/7512b8aea762325b501b5e14eca13f7295d6d5bb
X-GitHub-Login: smolsheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugin/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hu/hugin/package.nix b/pkgs/by-name/hu/hugin/package.nix
index 9d3bf5f3f330..c7e708700666 100644
--- a/pkgs/by-name/hu/hugin/package.nix
+++ b/pkgs/by-name/hu/hugin/package.nix
@@ -37,11 +37,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hugin";
-  version = "2025.0.1";
+  version = "2026.0.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/hugin/hugin-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-fPjrM6aohIzH+Bb69LyIOJIoiD1VExNtzLXLJDkSq3k=";
+    hash = "sha256-Yd6JF52XwrYBtGNroX39zyXUI+dfatUPhqy92b/03eQ=";
   };
 
   buildInputs = [
@@ -104,5 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Toolkit for stitching photographs and assembling panoramas, together with an easy to use graphical front end";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      sheep
+    ];
   };
 })
