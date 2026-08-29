From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.huaweicloudsdk: 3.1.211 -> 3.1.212
Date: Sat, 29 Aug 2026 10:44:41 +0000
Message-ID: <557661.patch.4e689caa3183@nixpkgs.nixlore.dev>
In-Reply-To: <557661@nixpkgs.nixlore.dev>
References: <557661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557661/commits/4e689caa318376f6497da443ed415a7c819c7e1c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huaweicloudsdk/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/huaweicloudsdk/default.nix b/pkgs/development/python-modules/huaweicloudsdk/default.nix
index baa55a587b5f..b2bf242058ef 100644
--- a/pkgs/development/python-modules/huaweicloudsdk/default.nix
+++ b/pkgs/development/python-modules/huaweicloudsdk/default.nix
@@ -11,14 +11,14 @@ let
     serviceName:
     buildPythonPackage (finalAttrs: {
       pname = "huaweicloudsdk${serviceName}";
-      version = "3.1.211";
+      version = "3.1.212";
       pyproject = true;
 
       src = fetchFromGitHub {
         owner = "huaweicloud";
         repo = "huaweicloud-sdk-python-v3";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-UcuWHYMnsgxMbB/RcBZkZYbRzZYEPP8Q8Ccur7iWrZk=";
+        hash = "sha256-/JqI+0KYcBx8nJ+6TkNWNGCrZM5W7YxFAX+Mrg62fas=";
       };
 
       sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-${serviceName}";
@@ -91,7 +91,6 @@ in
   huaweicloudsdkcodeartsrepo = buildHuaweiCloudSdkPackage "codeartsrepo";
   huaweicloudsdkcodecraft = buildHuaweiCloudSdkPackage "codecraft";
   huaweicloudsdkconfig = buildHuaweiCloudSdkPackage "config";
-  huaweicloudsdkcore = buildHuaweiCloudSdkPackage "core";
   huaweicloudsdkcpcs = buildHuaweiCloudSdkPackage "cpcs";
   huaweicloudsdkcph = buildHuaweiCloudSdkPackage "cph";
   huaweicloudsdkcpts = buildHuaweiCloudSdkPackage "cpts";
