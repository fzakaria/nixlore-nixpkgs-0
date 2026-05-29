From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterdisplay: 4.2.3 -> 4.3.4
Date: Fri, 29 May 2026 01:45:08 +0000
Message-ID: <525414.patch.a6f455063038@nixpkgs.nixlore.dev>
In-Reply-To: <525414@nixpkgs.nixlore.dev>
References: <525414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525414/commits/a6f4550630380936e018f1408f90897eb2620f54
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterdisplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/betterdisplay/package.nix b/pkgs/by-name/be/betterdisplay/package.nix
index ac5cb24922ff..de3ea22f032d 100644
--- a/pkgs/by-name/be/betterdisplay/package.nix
+++ b/pkgs/by-name/be/betterdisplay/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "betterdisplay";
-  version = "4.2.3";
+  version = "4.3.4";
 
   src = fetchurl {
     url = "https://github.com/waydabber/BetterDisplay/releases/download/v${finalAttrs.version}/BetterDisplay-v${finalAttrs.version}.dmg";
-    hash = "sha256-keJkdMDO213DUl2LAVqtx1joAmcUpU336Tj8AldCoKo=";
+    hash = "sha256-I0Ei9+TsbmsA6iFD1CwScgrU7OO9mL3fl3/uvCYS4JI=";
   };
 
   dontPatch = true;
