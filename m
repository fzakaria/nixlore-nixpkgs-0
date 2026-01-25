From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] awscli: 1.42.18 -> 1.44.26
Date: Sun, 25 Jan 2026 22:14:42 +0000
Message-ID: <483780.patch.62b5818d897a@nixpkgs.nixlore.dev>
In-Reply-To: <483780@nixpkgs.nixlore.dev>
References: <483780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483780/commits/62b5818d897accd3861578aabbba2abdd0583489
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/aws-cli/compare/1.42.18...1.44.26
---
 pkgs/by-name/aw/awscli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 35018deb4cf7..66bfedea5720 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -13,15 +13,15 @@ let
   self = python3Packages.buildPythonApplication rec {
     pname = "awscli";
     # N.B: if you change this, change botocore and boto3 to a matching version too
-    # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.42.18";
+    # check e.g. https://github.com/aws/aws-cli/blob/1.44.26/setup.py
+    version = "1.44.26";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "aws";
       repo = "aws-cli";
       tag = version;
-      hash = "sha256-f6CVQotsdvU2g/GjOMWPay/7FxxRvhtBrVZE5TLHTNY=";
+      hash = "sha256-Dck9yBgpgkq9Zoq9FodtaYyP83zz84nePJAsLHW8b2I=";
     };
 
     pythonRelaxDeps = [
