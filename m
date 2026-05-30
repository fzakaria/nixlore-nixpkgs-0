From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ifcopenshell: remove pcre
Date: Sat, 30 May 2026 18:52:01 +0000
Message-ID: <526080.patch.eb7522559601@nixpkgs.nixlore.dev>
In-Reply-To: <526080@nixpkgs.nixlore.dev>
References: <526080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526080/commits/eb752255960162eb2c343e815dc1e02bbeed25d6
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove pcre from buildInputs since it was
only used by the now removed opencollada
---
 pkgs/development/python-modules/ifcopenshell/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
index bcdde4021d10..a68a4d0f75f1 100644
--- a/pkgs/development/python-modules/ifcopenshell/default.nix
+++ b/pkgs/development/python-modules/ifcopenshell/default.nix
@@ -24,7 +24,6 @@
   mpfr,
   nlohmann_json,
   opencascade-occt_7_6,
-  pcre,
   zlib,
 
   # python deps
@@ -101,7 +100,6 @@ buildPythonPackage rec {
     mpfr
     nlohmann_json
     opencascade-occt
-    pcre
   ];
 
   propagatedBuildInputs = [
