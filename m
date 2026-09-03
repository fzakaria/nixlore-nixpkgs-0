From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.huaweicloudsdk: 3.1.212 -> 3.1.213
Date: Thu, 03 Sep 2026 20:59:56 +0000
Message-ID: <559644.patch.a01f9278327c@nixpkgs.nixlore.dev>
In-Reply-To: <559644@nixpkgs.nixlore.dev>
References: <559644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559644/commits/a01f9278327ca62ef9a5101ccfaadde5ba17a0cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huaweicloudsdk/default.nix | 6 +++---
 pkgs/top-level/python-packages.nix                         | 1 -
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/huaweicloudsdk/default.nix b/pkgs/development/python-modules/huaweicloudsdk/default.nix
index b2bf242058ef..19a315439d0b 100644
--- a/pkgs/development/python-modules/huaweicloudsdk/default.nix
+++ b/pkgs/development/python-modules/huaweicloudsdk/default.nix
@@ -11,14 +11,14 @@ let
     serviceName:
     buildPythonPackage (finalAttrs: {
       pname = "huaweicloudsdk${serviceName}";
-      version = "3.1.212";
+      version = "3.1.213";
       pyproject = true;
 
       src = fetchFromGitHub {
         owner = "huaweicloud";
         repo = "huaweicloud-sdk-python-v3";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-/JqI+0KYcBx8nJ+6TkNWNGCrZM5W7YxFAX+Mrg62fas=";
+        hash = "sha256-Bir0DWGN0xpfUfC9KMwu/kfzM8jWaqC7S6BUat49zEY=";
       };
 
       sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-${serviceName}";
@@ -46,7 +46,7 @@ in
   huaweicloudsdkaad = buildHuaweiCloudSdkPackage "aad";
   huaweicloudsdkagentarts = buildHuaweiCloudSdkPackage "agentarts";
   huaweicloudsdkagentidentity = buildHuaweiCloudSdkPackage "agentidentity";
-  huaweicloudsdkaidatalakejobserver = buildHuaweiCloudSdkPackage "aidatalakejobserver";
+  huaweicloudsdkaidatalake = buildHuaweiCloudSdkPackage "aidatalake";
   huaweicloudsdkantiddos = buildHuaweiCloudSdkPackage "antiddos";
   huaweicloudsdkaom = buildHuaweiCloudSdkPackage "aom";
   huaweicloudsdkaos = buildHuaweiCloudSdkPackage "aos";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16a6b384467e..eac44ea0def0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7841,7 +7841,6 @@ self: super: with self; {
     huaweicloudsdkaad
     huaweicloudsdkagentarts
     huaweicloudsdkagentidentity
-    huaweicloudsdkaidatalakejobserver
     huaweicloudsdkantiddos
     huaweicloudsdkaom
     huaweicloudsdkaos
