From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_umap:_3.4.1_=E2=86=92_3.4.2?=
Date: Wed, 26 Nov 2025 14:20:39 +0000
Message-ID: <465273.patch.a1fc87d7e5a4@nixpkgs.nixlore.dev>
In-Reply-To: <465273@nixpkgs.nixlore.dev>
References: <465273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465273/commits/a1fc87d7e5a4268a15b56b7dfff19355d03ac333
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
index b39ff14d5cc9..5991dff94f94 100644
--- a/pkgs/by-name/um/umap/package.nix
+++ b/pkgs/by-name/um/umap/package.nix
@@ -19,14 +19,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "umap";
-  version = "3.4.1";
+  version = "3.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "umap-project";
     repo = "umap";
     rev = version;
-    hash = "sha256-hTIf3ipdreV1YIbVbbyYAprwG2e5b9zFtIchLduwVTc=";
+    hash = "sha256-qQ0OwbwNP4g96QYNOid4Rywpv0xXIOfn5+5obi49m8Y=";
   };
 
   build-system = [
