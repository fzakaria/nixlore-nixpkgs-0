From: "Dilshad" <a-rustacean@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterdisplay: 5.1.1 -> 5.2.1
Date: Wed, 11 Nov 2026 12:16:29 +0000
Message-ID: <586693.patch.f1b85dcd3c6e@nixpkgs.nixlore.dev>
In-Reply-To: <586693@nixpkgs.nixlore.dev>
References: <586693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586693/commits/f1b85dcd3c6ecabb7b244f29e0ce67ce5d2c2997
X-GitHub-Login: a-rustacean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterdisplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/betterdisplay/package.nix b/pkgs/by-name/be/betterdisplay/package.nix
index 91aa990c7100..2039872add89 100644
--- a/pkgs/by-name/be/betterdisplay/package.nix
+++ b/pkgs/by-name/be/betterdisplay/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "betterdisplay";
-  version = "5.1.1";
+  version = "5.2.1";
 
   src = fetchurl {
     url = "https://github.com/waydabber/BetterDisplay/releases/download/v${finalAttrs.version}/BetterDisplay-v${finalAttrs.version}.dmg";
-    hash = "sha256-UzzgjJGgLg/corwORhQEloqxjTK72f0zFCGOGo1Rwd4=";
+    hash = "sha256-th9vFtU2qOuY8/aHP6plsPjI2MA/WtMU8q3fYwBhcQw=";
   };
 
   dontPatch = true;
