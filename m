From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyschlage: 2025.9.0 -> 2026.5.0
Date: Tue, 02 Jun 2026 18:02:52 +0000
Message-ID: <527233.patch.da8b127a612a@nixpkgs.nixlore.dev>
In-Reply-To: <527233@nixpkgs.nixlore.dev>
References: <527233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527233/commits/da8b127a612a48b655d4942c814fe7e251221be7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dknowles2/pyschlage/compare/2025.9.0...2026.5.0

Changelog: https://github.com/dknowles2/pyschlage/releases/tag/2026.5.0
---
 pkgs/development/python-modules/pyschlage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyschlage/default.nix b/pkgs/development/python-modules/pyschlage/default.nix
index 4cc4a8247a84..a8198b5a11bb 100644
--- a/pkgs/development/python-modules/pyschlage/default.nix
+++ b/pkgs/development/python-modules/pyschlage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pyschlage";
-  version = "2025.9.0";
+  version = "2026.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dknowles2";
     repo = "pyschlage";
     tag = version;
-    hash = "sha256-ROLtRN/J6LdL67CQ/Ui60RLMLNStb1CZlvQGt8xerOA=";
+    hash = "sha256-N4eL+SJleCEn9wk7Tk4/K1Unt8hfvsIG1Votn4eYUd4=";
   };
 
   build-system = [
