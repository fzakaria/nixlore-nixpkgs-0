From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytun-pmd3: 3.0.2 -> 3.0.3
Date: Sat, 31 Jan 2026 04:23:40 +0000
Message-ID: <485556.patch.287d13992544@nixpkgs.nixlore.dev>
In-Reply-To: <485556@nixpkgs.nixlore.dev>
References: <485556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485556/commits/287d13992544c9a0c9aee337d09e0e8a779d7675
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytun-pmd3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytun-pmd3/default.nix b/pkgs/development/python-modules/pytun-pmd3/default.nix
index 14dc2052fa59..f97ea5d77f9b 100644
--- a/pkgs/development/python-modules/pytun-pmd3/default.nix
+++ b/pkgs/development/python-modules/pytun-pmd3/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pytun-pmd3";
-  version = "3.0.2";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doronz88";
     repo = "pytun-pmd3";
     tag = "v${version}";
-    hash = "sha256-3x+z+O6isgVRbPK+INfG5nG/+Tb2CWvPHg4TosH91so=";
+    hash = "sha256-7kkQB+3MFq283JI2lbEBmpuV0S4KADibgIRBJWVp5Ug=";
   };
 
   build-system = [
