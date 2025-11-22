From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python313Packages.types-aiobotocore: remove obsolete modules
Date: Sat, 22 Nov 2025 16:46:34 +0000
Message-ID: <464043.patch.e09919801aaa@nixpkgs.nixlore.dev>
In-Reply-To: <464043@nixpkgs.nixlore.dev>
References: <464043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464043/commits/e09919801aaac242943f62f9a799638b50843bc8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-aiobotocore/update.sh        | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/types-aiobotocore/update.sh b/pkgs/development/python-modules/types-aiobotocore/update.sh
index 089a6b92267f..2a02df889ced 100755
--- a/pkgs/development/python-modules/types-aiobotocore/update.sh
+++ b/pkgs/development/python-modules/types-aiobotocore/update.sh
@@ -5,7 +5,7 @@ set -eu -o pipefail
 
 source_file=pkgs/development/python-modules/types-aiobotocore-packages/default.nix
 
-nix-update python312Packages.types-aiobotocore --commit --build
+nix-update python313Packages.types-aiobotocore --commit --build
 
 packages=(
   types-aiobotocore-accessanalyzer
@@ -160,7 +160,6 @@ packages=(
   types-aiobotocore-iotdeviceadvisor
   types-aiobotocore-iotevents
   types-aiobotocore-iotevents-data
-  types-aiobotocore-iotfleethub
   types-aiobotocore-iotfleetwise
   types-aiobotocore-iotsecuretunneling
   types-aiobotocore-iotsitewise
@@ -197,8 +196,6 @@ packages=(
   types-aiobotocore-location
   types-aiobotocore-logs
   types-aiobotocore-lookoutequipment
-  types-aiobotocore-lookoutmetrics
-  types-aiobotocore-lookoutvision
   types-aiobotocore-m2
   types-aiobotocore-machinelearning
   types-aiobotocore-macie2
@@ -235,8 +232,6 @@ packages=(
   types-aiobotocore-omics
   types-aiobotocore-opensearch
   types-aiobotocore-opensearchserverless
-  types-aiobotocore-opsworks
-  types-aiobotocore-opsworkscm
   types-aiobotocore-organizations
   types-aiobotocore-osis
   types-aiobotocore-outposts
@@ -255,8 +250,6 @@ packages=(
   types-aiobotocore-polly
   types-aiobotocore-pricing
   types-aiobotocore-proton
-  types-aiobotocore-qldb
-  types-aiobotocore-qldb-session
   types-aiobotocore-quicksight
   types-aiobotocore-ram
   types-aiobotocore-rbin
@@ -270,7 +263,6 @@ packages=(
   types-aiobotocore-resource-explorer-2
   types-aiobotocore-resource-groups
   types-aiobotocore-resourcegroupstaggingapi
-  types-aiobotocore-robomaker
   types-aiobotocore-rolesanywhere
   types-aiobotocore-route53
   types-aiobotocore-route53-recovery-cluster
@@ -306,7 +298,6 @@ packages=(
   types-aiobotocore-shield
   types-aiobotocore-signer
   types-aiobotocore-simspaceweaver
-  types-aiobotocore-sms
   types-aiobotocore-snow-device-management
   types-aiobotocore-snowball
   types-aiobotocore-sns
