From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oracledb: 26.0.1 -> 26.1.0
Date: Mon, 02 Nov 2026 00:32:33 +0000
Message-ID: <582028.patch.0168906d7d11@nixpkgs.nixlore.dev>
In-Reply-To: <582028@nixpkgs.nixlore.dev>
References: <582028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582028/commits/0168906d7d11688b795a692002e0dff507cd4471
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oracledb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oracledb/default.nix b/pkgs/development/python-modules/oracledb/default.nix
index 780dea4780a2..9c50e963fcdf 100644
--- a/pkgs/development/python-modules/oracledb/default.nix
+++ b/pkgs/development/python-modules/oracledb/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oracledb";
-  version = "26.0.1";
+  version = "26.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     repo = "python-oracledb";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-PeXgi03CO6pMtxll1BsCCygMhzKBn1C0+gzvRDfedcA=";
+    hash = "sha256-GVzdqsDAQNeRPLDWwFNhOM+P/VZlQpLdNAv5QzHG438=";
   };
 
   build-system = [
