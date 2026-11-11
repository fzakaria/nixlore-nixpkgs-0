From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-aiobotocore-*: disable obsolete modules
Date: Wed, 11 Nov 2026 00:39:40 +0000
Message-ID: <586501.patch.21f942de96ab@nixpkgs.nixlore.dev>
In-Reply-To: <586501@nixpkgs.nixlore.dev>
References: <586501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586501/commits/21f942de96abaf9105243c629945f7b67a3250fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-aiobotocore/update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/types-aiobotocore/update.sh b/pkgs/development/python-modules/types-aiobotocore/update.sh
index 5d30fee1650d..263a741754a7 100755
--- a/pkgs/development/python-modules/types-aiobotocore/update.sh
+++ b/pkgs/development/python-modules/types-aiobotocore/update.sh
@@ -134,8 +134,8 @@ packages=(
   types-aiobotocore-es
   types-aiobotocore-events
   # types-aiobotocore-evidently
-  types-aiobotocore-finspace
-  types-aiobotocore-finspace-data
+  # types-aiobotocore-finspace
+  # types-aiobotocore-finspace-data
   types-aiobotocore-firehose
   types-aiobotocore-fis
   types-aiobotocore-fms
@@ -336,7 +336,7 @@ packages=(
   types-aiobotocore-textract
   types-aiobotocore-timestream-query
   types-aiobotocore-timestream-write
-  types-aiobotocore-tnb
+  # types-aiobotocore-tnb
   types-aiobotocore-transcribe
   types-aiobotocore-transfer
   types-aiobotocore-translate
