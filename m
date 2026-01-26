From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydocket: 0.16.6 -> 0.17.2b3
Date: Mon, 26 Jan 2026 09:38:16 +0000
Message-ID: <483920.patch.6665fca29de7@nixpkgs.nixlore.dev>
In-Reply-To: <483920@nixpkgs.nixlore.dev>
References: <483920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483920/commits/6665fca29de72c5cea6ce695470cba2f753f8c37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydocket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
index f8cce754991b..a94e3f4ebd3a 100644
--- a/pkgs/development/python-modules/pydocket/default.nix
+++ b/pkgs/development/python-modules/pydocket/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydocket";
-  version = "0.16.6";
+  version = "0.17.2b3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chrisguidry";
     repo = "docket";
     tag = finalAttrs.version;
-    hash = "sha256-elndLtFcPpXPSOCsXdmvspbTJoRBEjkPegkkk0bw2xw=";
+    hash = "sha256-0WpHFbHt0fxDwCTliy7IquXir02KqJ+7acVbPmtdncI=";
   };
 
   build-system = [
