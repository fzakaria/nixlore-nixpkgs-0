From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.types-aiobotocore-*: update script
Date: Wed, 04 Feb 2026 22:07:23 +0000
Message-ID: <487057.patch.5a23dd1b3154@nixpkgs.nixlore.dev>
In-Reply-To: <487057@nixpkgs.nixlore.dev>
References: <487057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487057/commits/5a23dd1b31548c72380782702d10cd12a63c004a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-aiobotocore/update.sh      | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/types-aiobotocore/update.sh b/pkgs/development/python-modules/types-aiobotocore/update.sh
index 67c2d737caca..793c4d1f0680 100755
--- a/pkgs/development/python-modules/types-aiobotocore/update.sh
+++ b/pkgs/development/python-modules/types-aiobotocore/update.sh
@@ -5,7 +5,7 @@ set -eu -o pipefail
 
 source_file=pkgs/development/python-modules/types-aiobotocore-packages/default.nix
 
-nix-update python313Packages.types-aiobotocore --commit --build
+nix-update python314Packages.types-aiobotocore --commit --build
 
 packages=(
   types-aiobotocore-accessanalyzer
@@ -73,7 +73,7 @@ packages=(
   types-aiobotocore-codeguru-security
   types-aiobotocore-codeguruprofiler
   types-aiobotocore-codepipeline
-  types-aiobotocore-codestar
+  # types-aiobotocore-codestar
   types-aiobotocore-codestar-connections
   types-aiobotocore-codestar-notifications
   types-aiobotocore-cognito-identity
@@ -124,7 +124,7 @@ packages=(
   types-aiobotocore-eks
   types-aiobotocore-elasticache
   types-aiobotocore-elasticbeanstalk
-  types-aiobotocore-elastictranscoder
+  # types-aiobotocore-elastictranscoder
   types-aiobotocore-elb
   types-aiobotocore-elbv2
   types-aiobotocore-emr
@@ -263,9 +263,10 @@ packages=(
   types-aiobotocore-qapps
   types-aiobotocore-qbusiness
   types-aiobotocore-qconnect
-  types-aiobotocore-qldb
-  types-aiobotocore-qldb-session
-  types-aiobotocore-quicksight  types-aiobotocore-ram
+  # types-aiobotocore-qldb
+  # types-aiobotocore-qldb-session
+  types-aiobotocore-quicksight
+  types-aiobotocore-ram
   types-aiobotocore-rbin
   types-aiobotocore-rds
   types-aiobotocore-rds-data
