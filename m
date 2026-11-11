From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coffea: 2026.9.0 -> 2026.11.0
Date: Wed, 11 Nov 2026 20:56:33 +0000
Message-ID: <586903.patch.09ddd2c2fe9a@nixpkgs.nixlore.dev>
In-Reply-To: <586903@nixpkgs.nixlore.dev>
References: <586903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586903/commits/09ddd2c2fe9a8de28965fc2c712a5880628d377c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/coffea/compare/v2026.9.0...v2026.11.0

Changelog: https://github.com/scikit-hep/coffea/releases/tag/v2026.11.0
---
 pkgs/development/python-modules/coffea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index 2261c75d2c83..a5b30bd312fa 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -44,14 +44,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coffea";
-  version = "2026.9.0";
+  version = "2026.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "coffea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zVcTAlL4Wl6oUm2VOmX0zBgsHbEyI93RNQwf4NBhE9s=";
+    hash = "sha256-LYfZR36HEmNrv4iB0CDdrFz5d5tlVAT5OvcyXPxLsxI=";
   };
 
   build-system = [
