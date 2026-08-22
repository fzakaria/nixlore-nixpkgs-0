From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.huaweicloudsdk*: 3.1.210 -> 3.1.211
Date: Sat, 22 Aug 2026 08:47:39 +0000
Message-ID: <555332.patch.d7d075090e66@nixpkgs.nixlore.dev>
In-Reply-To: <555332@nixpkgs.nixlore.dev>
References: <555332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555332/commits/d7d075090e6665759466b7ad6d571e3d7747c9fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huaweicloudsdk/default.nix | 6 ++++--
 pkgs/top-level/python-packages.nix                         | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huaweicloudsdk/default.nix b/pkgs/development/python-modules/huaweicloudsdk/default.nix
index 6b9bdd084a6d..baa55a587b5f 100644
--- a/pkgs/development/python-modules/huaweicloudsdk/default.nix
+++ b/pkgs/development/python-modules/huaweicloudsdk/default.nix
@@ -11,14 +11,14 @@ let
     serviceName:
     buildPythonPackage (finalAttrs: {
       pname = "huaweicloudsdk${serviceName}";
-      version = "3.1.210";
+      version = "3.1.211";
       pyproject = true;
 
       src = fetchFromGitHub {
         owner = "huaweicloud";
         repo = "huaweicloud-sdk-python-v3";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-F8qJVDuGM1YD4dmdcaRaDGHkGbV/w6onAQ8dbvS8hrk=";
+        hash = "sha256-UcuWHYMnsgxMbB/RcBZkZYbRzZYEPP8Q8Ccur7iWrZk=";
       };
 
       sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-${serviceName}";
@@ -46,6 +46,7 @@ in
   huaweicloudsdkaad = buildHuaweiCloudSdkPackage "aad";
   huaweicloudsdkagentarts = buildHuaweiCloudSdkPackage "agentarts";
   huaweicloudsdkagentidentity = buildHuaweiCloudSdkPackage "agentidentity";
+  huaweicloudsdkaidatalakejobserver = buildHuaweiCloudSdkPackage "aidatalakejobserver";
   huaweicloudsdkantiddos = buildHuaweiCloudSdkPackage "antiddos";
   huaweicloudsdkaom = buildHuaweiCloudSdkPackage "aom";
   huaweicloudsdkaos = buildHuaweiCloudSdkPackage "aos";
@@ -90,6 +91,7 @@ in
   huaweicloudsdkcodeartsrepo = buildHuaweiCloudSdkPackage "codeartsrepo";
   huaweicloudsdkcodecraft = buildHuaweiCloudSdkPackage "codecraft";
   huaweicloudsdkconfig = buildHuaweiCloudSdkPackage "config";
+  huaweicloudsdkcore = buildHuaweiCloudSdkPackage "core";
   huaweicloudsdkcpcs = buildHuaweiCloudSdkPackage "cpcs";
   huaweicloudsdkcph = buildHuaweiCloudSdkPackage "cph";
   huaweicloudsdkcpts = buildHuaweiCloudSdkPackage "cpts";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c758eae7bd90..bfcf4e8a161f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7821,6 +7821,7 @@ self: super: with self; {
     huaweicloudsdkaad
     huaweicloudsdkagentarts
     huaweicloudsdkagentidentity
+    huaweicloudsdkaidatalakejobserver
     huaweicloudsdkantiddos
     huaweicloudsdkaom
     huaweicloudsdkaos
