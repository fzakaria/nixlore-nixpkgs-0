From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.atopile-easyeda2kicad: 0.9.5 -> 0.9.6
Date: Thu, 14 Aug 2025 12:56:19 +0000
Message-ID: <433659.patch.c9adee3b91fc@nixpkgs.nixlore.dev>
In-Reply-To: <433659@nixpkgs.nixlore.dev>
References: <433659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433659/commits/c9adee3b91fc135f6b06b4e36a48f3438676794b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atopile-easyeda2kicad/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix b/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
index 1b91aa1437fe..d21d42382cfc 100644
--- a/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
+++ b/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "atopile-easyeda2kicad";
-  version = "0.9.5";
+  version = "0.9.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "atopile";
     repo = "easyeda2kicad.py";
     tag = "v${version}";
-    hash = "sha256-TLGLNe/Lk2WpYMzmX2iK3S27/QRqTOdHqO8XIMZSda4=";
+    hash = "sha256-0d7lcs/aWSwxGBEIGkEcKc7SwBCqjBdoJIlCnLh8RFA=";
   };
 
   build-system = [
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   meta = {
     description = "Convert any LCSC components (including EasyEDA) to KiCad library";
     homepage = "https://github.com/atopile/easyeda2kicad.py";
-    changelog = "https://github.com/atopile/easyeda2kicad.py/releases/tag/v${version}";
+    changelog = "https://github.com/atopile/easyeda2kicad.py/releases/tag/${src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ sigmanificient ];
     mainProgram = "easyeda2kicad";
