From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.viser: update github org name
Date: Wed, 29 Apr 2026 22:59:53 +0000
Message-ID: <514883.patch.a924ba8266d6@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883/commits/a924ba8266d6241500cdb51f0b96db41d7d0012a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the hash is unchanged, but that trigger a rebuild

thanks https://github.com/NixOS/nixpkgs/issues/514132
---
 pkgs/development/python-modules/viser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 169aa0c75566..13316cf2e98f 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -55,7 +55,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nerfstudio-project";
+    owner = "viser-project";
     repo = "viser";
     tag = "v${version}";
     hash = "sha256-usnvEvuBNPrqRXV7jh0qw1ppmZgAe1CUhAwd/M5CvC0=";
@@ -145,7 +145,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/nerfstudio-project/viser/releases/tag/${src.tag}";
+    changelog = "https://github.com/viser-project/viser/releases/tag/${src.tag}";
     description = "Web-based 3D visualization + Python";
     homepage = "https://github.com/nerfstudio-project/viser";
     license = lib.licenses.asl20;
