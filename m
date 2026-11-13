From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.raygeo: 1.76.0 -> 1.102.0
Date: Fri, 13 Nov 2026 13:48:08 +0000
Message-ID: <587686.patch.9aa45d2a93cd@nixpkgs.nixlore.dev>
In-Reply-To: <587686@nixpkgs.nixlore.dev>
References: <587686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587686/commits/9aa45d2a93cd264a88c29fde24512fd27ece7485
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/raygeo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/raygeo/default.nix b/pkgs/development/python-modules/raygeo/default.nix
index 4d468f93dfc3..aa71062139c1 100644
--- a/pkgs/development/python-modules/raygeo/default.nix
+++ b/pkgs/development/python-modules/raygeo/default.nix
@@ -22,19 +22,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "raygeo";
-  version = "1.76.0";
+  version = "1.102.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "barebaric";
     repo = "raygeo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eTUM9mgt02i3e2g9kIaHCtPtetkSBGtBeMniwP/GH5U=";
+    hash = "sha256-qpl6qlOy0c7qclsr14jAnPD1zuK0XQD6xkHXx4RMPgM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-0TyUurWGFKHgLvrLJBRFZC/0vWaLf+SxE+lnHMMT3WI=";
+    hash = "sha256-0d2eokrO5ze5T3Wv89d1G/z7s+bKbVIBi76UCSVs3BA=";
   };
 
   nativeBuildInputs = [
