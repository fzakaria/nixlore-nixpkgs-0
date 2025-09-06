From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] awscli: 1.42.4 -> 1.42.18
Date: Sat, 06 Sep 2025 04:24:31 +0000
Message-ID: <440582.patch.238f4f85a3be@nixpkgs.nixlore.dev>
In-Reply-To: <440582@nixpkgs.nixlore.dev>
References: <440582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440582/commits/238f4f85a3be3b7a226f40f4db2e057e4503b9ec
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/aws-cli/compare/1.42.4...1.42.18

Changelog: https://github.com/aws/aws-cli/blob/1.42.18/CHANGELOG.rst
---
 pkgs/by-name/aw/awscli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 298f46a9773c..35018deb4cf7 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -14,14 +14,14 @@ let
     pname = "awscli";
     # N.B: if you change this, change botocore and boto3 to a matching version too
     # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.42.4";
+    version = "1.42.18";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "aws";
       repo = "aws-cli";
       tag = version;
-      hash = "sha256-vkQFhSsK9MWhp+jvomkVdjxXuBOH4GnFgz/9jtPRNIs=";
+      hash = "sha256-f6CVQotsdvU2g/GjOMWPay/7FxxRvhtBrVZE5TLHTNY=";
     };
 
     pythonRelaxDeps = [
