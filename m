From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.saiph: 3.0.2 -> 3.0.3
Date: Sat, 05 Dec 2026 13:13:08 +0000
Message-ID: <597919.patch.36077df349bb@nixpkgs.nixlore.dev>
In-Reply-To: <597919@nixpkgs.nixlore.dev>
References: <597919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597919/commits/36077df349bb3e2ea0aa0b582c6ff5bba0f90c58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/saiph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/saiph/default.nix b/pkgs/development/python-modules/saiph/default.nix
index 49d70fca042a..a146628d0d59 100644
--- a/pkgs/development/python-modules/saiph/default.nix
+++ b/pkgs/development/python-modules/saiph/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "saiph";
-  version = "3.0.2";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octopize";
     repo = "saiph";
     tag = "saiph-v${finalAttrs.version}";
-    hash = "sha256-x1S9QLPm0/+oWeYxt4RO9gZzh0qMfzRczTotCd6+07s=";
+    hash = "sha256-HshpPthZoN7DxBv9W+897DPGFW6EclDiPB7Ss/UButI=";
   };
 
   build-system = [
