From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.types-aiobotocore-*: disable module wil be obsolete soon
Date: Wed, 11 Mar 2026 10:07:52 +0000
Message-ID: <498793.patch.e2f940aedc36@nixpkgs.nixlore.dev>
In-Reply-To: <498793@nixpkgs.nixlore.dev>
References: <498793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498793/commits/e2f940aedc367dd7d5aba2b9136fcd6c06dc34dc
X-GitHub-Login: ProHaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-aiobotocore/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-aiobotocore/update.sh b/pkgs/development/python-modules/types-aiobotocore/update.sh
index dd4ba1988e91..92926329d1d6 100755
--- a/pkgs/development/python-modules/types-aiobotocore/update.sh
+++ b/pkgs/development/python-modules/types-aiobotocore/update.sh
@@ -133,7 +133,7 @@ packages=(
   types-aiobotocore-entityresolution
   types-aiobotocore-es
   types-aiobotocore-events
-  types-aiobotocore-evidently
+  # types-aiobotocore-evidently
   types-aiobotocore-finspace
   types-aiobotocore-finspace-data
   types-aiobotocore-firehose
@@ -165,7 +165,7 @@ packages=(
   types-aiobotocore-iot
   types-aiobotocore-iot-data
   types-aiobotocore-iot-jobs-data
-  types-aiobotocore-iotanalytics
+  # types-aiobotocore-iotanalytics
   types-aiobotocore-iotdeviceadvisor
   types-aiobotocore-iotevents
   types-aiobotocore-iotevents-data
