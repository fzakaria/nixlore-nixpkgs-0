From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.3.31 -> 2.3.32
Date: Sun, 22 Nov 2026 08:30:00 +0000
Message-ID: <591640.patch.f5587de50f39@nixpkgs.nixlore.dev>
In-Reply-To: <591640@nixpkgs.nixlore.dev>
References: <591640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591640/commits/f5587de50f39303b330d2eef183b9ad88837a8f4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.31...2.3.32

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.3.32
---
 pkgs/development/python-modules/mhcflurry/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 2e5a1e8ee92b..5abcef87748b 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -16,6 +16,7 @@
   mhcgnomes,
   numpy,
   pandas,
+  platformdirs,
   pyyaml,
   scikit-learn,
   threadpoolctl,
@@ -31,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.31";
+  version = "2.3.32";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-IEzk4FUD4KfjwPyvdAsbTUpy4UeKeO2YH8RhKcg6H2Q=";
+    hash = "sha256-Jrgvg8wU3dClo9sHErp6Jku4E/QLdxTGVdJdh+HBJeE=";
   };
 
   build-system = [
@@ -54,6 +55,7 @@ buildPythonPackage (finalAttrs: {
     mhcgnomes
     numpy
     pandas
+    platformdirs
     pyyaml
     scikit-learn
     threadpoolctl
