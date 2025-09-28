From: "veyndan" <veyndan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterdisplay: 3.4.1 -> 4.0.4
Date: Sun, 28 Sep 2025 19:10:43 +0000
Message-ID: <446971.patch.76ad55703552@nixpkgs.nixlore.dev>
In-Reply-To: <446971@nixpkgs.nixlore.dev>
References: <446971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446971/commits/76ad557035522d597d3c507f8b94de3093a60a71
X-GitHub-Login: veyndan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterdisplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/betterdisplay/package.nix b/pkgs/by-name/be/betterdisplay/package.nix
index 295876fd9c32..fa2c511d2b8c 100644
--- a/pkgs/by-name/be/betterdisplay/package.nix
+++ b/pkgs/by-name/be/betterdisplay/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "betterdisplay";
-  version = "3.4.1";
+  version = "4.0.4";
 
   src = fetchurl {
     url = "https://github.com/waydabber/BetterDisplay/releases/download/v${finalAttrs.version}/BetterDisplay-v${finalAttrs.version}.dmg";
-    hash = "sha256-GTyFtW0qlYjrGl8eFuXFGudlx7304wb4KxqHKFzsH+c=";
+    hash = "sha256-njk1epuekOiBN8Exkxs9J2OHVP4xu4on42F+TPlW75M=";
   };
 
   dontPatch = true;
