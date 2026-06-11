From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everdo: 1.9.0 -> 1.11.9
Date: Thu, 11 Jun 2026 12:38:45 +0000
Message-ID: <530715.patch.ba93b1ff1a98@nixpkgs.nixlore.dev>
In-Reply-To: <530715@nixpkgs.nixlore.dev>
References: <530715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530715/commits/ba93b1ff1a98e67d5c00cf0865dd6487da0984d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everdo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/everdo/package.nix b/pkgs/by-name/ev/everdo/package.nix
index 3dc11174021b..b4f74e40f83b 100644
--- a/pkgs/by-name/ev/everdo/package.nix
+++ b/pkgs/by-name/ev/everdo/package.nix
@@ -5,11 +5,11 @@
 }:
 let
   pname = "everdo";
-  version = "1.9.0";
+  version = "1.11.9";
 
   src = fetchurl {
     url = "https://downloads.everdo.net/electron/Everdo-${version}.AppImage";
-    hash = "sha256-mM2rCjK548kjNR60Mr/YxBiVk+jxuVU01B9GHfIp1Mk=";
+    hash = "sha256-67b0gSoVcCIfkFRUL3afgB6eYj5YEuvDTtQgTIwV9S0=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
