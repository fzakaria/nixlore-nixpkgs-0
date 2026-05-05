From: "sportshead" <me@sportshead.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unnaturalscrollwheels: 1.3.0 -> 1.4.0
Date: Tue, 05 May 2026 15:28:27 +0000
Message-ID: <516913.patch.05ccc3414df7@nixpkgs.nixlore.dev>
In-Reply-To: <516913@nixpkgs.nixlore.dev>
References: <516913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516913/commits/05ccc3414df74764b385f6230c5aa8500aba6b96
X-GitHub-Login: sportshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unnaturalscrollwheels/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unnaturalscrollwheels/package.nix b/pkgs/by-name/un/unnaturalscrollwheels/package.nix
index 5516714dc498..d384a51f8622 100644
--- a/pkgs/by-name/un/unnaturalscrollwheels/package.nix
+++ b/pkgs/by-name/un/unnaturalscrollwheels/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "unnaturalscrollwheels";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchurl {
     url = "https://github.com/ther0n/UnnaturalScrollWheels/releases/download/${finalAttrs.version}/UnnaturalScrollWheels-${finalAttrs.version}.dmg";
-    sha256 = "1c6vlf0kc7diz0hb1fmrqaj7kzzfvr65zcchz6xv5cxf0md4n70r";
+    hash = "sha256-KJQnV/XWM+JpW3O29nyGo64Jte6Gw3I54bXfFSAkUrc=";
   };
   sourceRoot = ".";
 
