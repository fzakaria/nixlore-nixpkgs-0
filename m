From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polylith: 0.3.32 -> 0.3.33
Date: Sun, 13 Sep 2026 19:37:25 +0000
Message-ID: <562993.patch.8d2fe0d23ff3@nixpkgs.nixlore.dev>
In-Reply-To: <562993@nixpkgs.nixlore.dev>
References: <562993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562993/commits/8d2fe0d23ff37e705dbb5275ffd8a2da11ffa4fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polylith/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polylith/package.nix b/pkgs/by-name/po/polylith/package.nix
index d642bd72b287..1caaffc5bf8d 100644
--- a/pkgs/by-name/po/polylith/package.nix
+++ b/pkgs/by-name/po/polylith/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "polylith";
-  version = "0.3.32";
+  version = "0.3.33";
 
   src = fetchurl {
     url = "https://github.com/polyfy/polylith/releases/download/v${finalAttrs.version}/poly-${finalAttrs.version}.jar";
-    sha256 = "sha256-bfF7YXGA6StGF1jZor/TZQ6tNU28Z8kcaiPdkmjljx4=";
+    sha256 = "sha256-t3WCANee9WwmdYnQldfGp4zEhAH+rFBxR1jPNdOIoio=";
   };
 
   dontUnpack = true;
