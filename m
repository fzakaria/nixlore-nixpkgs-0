From: "Martin Kontsek" <martinkontsek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] winbox4: 4.4 -> 4.5
Date: Wed, 11 Nov 2026 09:15:36 +0000
Message-ID: <586630.patch.54cbb68d3da8@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/54cbb68d3da8bf25837052e0903b7ea9d2b9bded
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6438d0058bdf4e270b02008bd81fe2435b241683)
---
 pkgs/by-name/wi/winbox4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
index c073609988d5..d2b0fa5cf161 100644
--- a/pkgs/by-name/wi/winbox4/package.nix
+++ b/pkgs/by-name/wi/winbox4/package.nix
@@ -5,7 +5,7 @@
 }:
 let
   pname = "winbox";
-  version = "4.4";
+  version = "4.5";
 
   metaCommon = {
     description = "Graphical configuration utility for RouterOS-based devices";
@@ -23,13 +23,13 @@ let
   x86_64-zip = callPackage ./build-from-zip.nix {
     inherit pname version metaCommon;
 
-    hash = "sha256-SbH6q6tVgExJGqKUfvut6WeBXVPfdpjMeHagwdY2zcE=";
+    hash = "sha256-UZKBcInrkaxdA+3GhmGyYD74H4CYYnq0/ZQltsx1RqI=";
   };
 
   x86_64-dmg = callPackage ./build-from-dmg.nix {
     inherit pname version metaCommon;
 
-    hash = "sha256-v/Bw+0EBkdVRyZiNR3lv99JF0napgbFKkMpvhpi+Shg=";
+    hash = "sha256-W3Sr0F4oaYNV3WOlKy0Rud7vBrfymkx5xrkezI+JBL8=";
   };
 in
 (if stdenvNoCC.hostPlatform.isDarwin then x86_64-dmg else x86_64-zip).overrideAttrs (oldAttrs: {
