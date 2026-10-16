From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spsdk-mcu-link: 0.6.14 -> 0.6.18
Date: Fri, 16 Oct 2026 06:36:48 +0000
Message-ID: <574724.patch.43c3cee81cc4@nixpkgs.nixlore.dev>
In-Reply-To: <574724@nixpkgs.nixlore.dev>
References: <574724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574724/commits/43c3cee81cc4b26b3d2103ec7b8223e1b5dc6872
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk-mcu-link/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spsdk-mcu-link/default.nix b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
index ce5a2a82d6ec..ecba18a9a62e 100644
--- a/pkgs/development/python-modules/spsdk-mcu-link/default.nix
+++ b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spsdk-mcu-link";
-  version = "0.6.14";
+  version = "0.6.18";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "spsdk_mcu_link";
     inherit (finalAttrs) version;
-    hash = "sha256-9zcBx/apHX1RG0HbVvl/KzfCi4FRC56U2iSt6l1Urh8=";
+    hash = "sha256-YOJpnh525r08FDXUVNA/GYNLMjjqCs1E852A9lt/gHc=";
   };
 
   build-system = [
