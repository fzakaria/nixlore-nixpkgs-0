From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.types-aiobotocore-*: disable obsolete modules
Date: Sat, 01 Aug 2026 22:28:33 +0000
Message-ID: <548245.patch.cb08bcb4018e@nixpkgs.nixlore.dev>
In-Reply-To: <548245@nixpkgs.nixlore.dev>
References: <548245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548245/commits/cb08bcb4018e13379407cd13a546d9b94192244d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-aiobotocore/update.sh            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/types-aiobotocore/update.sh b/pkgs/development/python-modules/types-aiobotocore/update.sh
index 92926329d1d6..5d30fee1650d 100755
--- a/pkgs/development/python-modules/types-aiobotocore/update.sh
+++ b/pkgs/development/python-modules/types-aiobotocore/update.sh
@@ -167,8 +167,8 @@ packages=(
   types-aiobotocore-iot-jobs-data
   # types-aiobotocore-iotanalytics
   types-aiobotocore-iotdeviceadvisor
-  types-aiobotocore-iotevents
-  types-aiobotocore-iotevents-data
+  # types-aiobotocore-iotevents
+  # types-aiobotocore-iotevents-data
   types-aiobotocore-iotfleetwise
   types-aiobotocore-iotsecuretunneling
   types-aiobotocore-iotsitewise
@@ -245,7 +245,7 @@ packages=(
   types-aiobotocore-organizations
   types-aiobotocore-osis
   types-aiobotocore-outposts
-  types-aiobotocore-panorama
+  # types-aiobotocore-panorama
   types-aiobotocore-payment-cryptography
   types-aiobotocore-payment-cryptography-data
   types-aiobotocore-personalize
@@ -314,7 +314,7 @@ packages=(
   types-aiobotocore-sesv2
   types-aiobotocore-shield
   types-aiobotocore-signer
-  types-aiobotocore-simspaceweaver
+  # types-aiobotocore-simspaceweaver
   types-aiobotocore-snow-device-management
   types-aiobotocore-snowball
   types-aiobotocore-sns
