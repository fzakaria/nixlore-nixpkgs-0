From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.alibabacloud-darabonba-encode-util: 0.0.2 -> 0.0.3
Date: Thu, 23 Jul 2026 18:10:55 +0000
Message-ID: <544946.patch.5f716340c9d5@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/5f716340c9d5c90165f0f35716fd764cdbb6a468
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../alibabacloud-darabonba-encode-util/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-darabonba-encode-util/default.nix b/pkgs/development/python-modules/alibabacloud-darabonba-encode-util/default.nix
index 3b630f976cfb..5f20c5a8b646 100644
--- a/pkgs/development/python-modules/alibabacloud-darabonba-encode-util/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-darabonba-encode-util/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-darabonba-encode-util";
-  version = "0.0.2";
+  version = "0.0.3";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_darabonba_encode_util";
     inherit (finalAttrs) version;
-    hash = "sha256-8cSE8nbWBFD6SbSymHGU50H8svf6rn8ofArmWryF/U0=";
+    hash = "sha256-8pPtX1kz6XBhpR2ArrS9xNOLxn9uCspu2nxdeBSyHEY=";
   };
 
   build-system = [ setuptools ];
