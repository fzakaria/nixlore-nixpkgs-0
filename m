From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.aws-sam-translator: 1.103.0 -> 1.106.0
Date: Sun, 25 Jan 2026 22:14:40 +0000
Message-ID: <483780.patch.4e9ff73b2c5e@nixpkgs.nixlore.dev>
In-Reply-To: <483780@nixpkgs.nixlore.dev>
References: <483780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483780/commits/4e9ff73b2c5e1df2c25e980a85f61a3602892433
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/serverless-application-model/compare/v1.103.0...v1.106.0

Changelog: https://github.com/aws/serverless-application-model/releases/tag/v1.106.0
---
 .../development/python-modules/aws-sam-translator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index ff59db6ac3d8..33ced09ce46b 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "aws-sam-translator";
-  version = "1.103.0";
+  version = "1.106.0";
   pyproject = true;
 
   # https://github.com/aws/serverless-application-model/issues/3831
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "aws";
     repo = "serverless-application-model";
     tag = "v${version}";
-    hash = "sha256-FW7tmXsD4VfR/c6IJUCvsYPYLIisaEqAhD0sp9ufA/s=";
+    hash = "sha256-9KrBoa50lgZcqe/wzt05TsuUYbjRuQXgXTVHjDKBmr4=";
   };
 
   postPatch = ''
