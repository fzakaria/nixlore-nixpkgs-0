From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.208 -> 3.1.209
Date: Fri, 20 Nov 2026 01:54:01 +0000
Message-ID: <590703.patch.a01e7403edb1@nixpkgs.nixlore.dev>
In-Reply-To: <590703@nixpkgs.nixlore.dev>
References: <590703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590703/commits/a01e7403edb1bbf075ecdb3c19c568a97634732b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 111cc3d6f77c..156998f6669d 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.208";
+  version = "3.1.209";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-wtSK2DHHgvV+90SgCgq+vM+6FSV89yJR9xx496hQCM4=";
+    hash = "sha256-yNrXwTVm6mYbXpPISeAcMkvzRP51LAaVcEFFXeJrcx8=";
   };
 
   build-system = [ setuptools ];
