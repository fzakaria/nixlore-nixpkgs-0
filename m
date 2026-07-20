From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/87] python3Packages.alibabacloud-darabonba-encode-util: 0.0.2 -> 0.0.3
Date: Mon, 20 Jul 2026 10:40:33 +0000
Message-ID: <543801.patch.5a5b634c4466@nixpkgs.nixlore.dev>
In-Reply-To: <543801@nixpkgs.nixlore.dev>
References: <543801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543801/commits/5a5b634c44667b962ec344f1e93379c78d1977d2
X-GitHub-Login: a-kenji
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
