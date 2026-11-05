From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gliner: 0.2.29 -> 0.2.30
Date: Thu, 05 Nov 2026 19:11:17 +0000
Message-ID: <583746.patch.e9f3abd651ea@nixpkgs.nixlore.dev>
In-Reply-To: <583746@nixpkgs.nixlore.dev>
References: <583746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583746/commits/e9f3abd651ea4a37a7b97d43e820ee1f4d328df1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gliner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gliner/default.nix b/pkgs/development/python-modules/gliner/default.nix
index a6911bcb66ea..36e1e87e3749 100644
--- a/pkgs/development/python-modules/gliner/default.nix
+++ b/pkgs/development/python-modules/gliner/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gliner";
-  version = "0.2.29";
+  version = "0.2.30";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "urchade";
     repo = "GLiNER";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y/oj8iP9IOyWxDYX61fSVUReiOXL8jDxKrXF9n9700I=";
+    hash = "sha256-x/1FNJ9r+NhGoR5+CPgQuSCO0W1TkkyZXI+Uj/Jf5Co=";
   };
 
   build-system = [
