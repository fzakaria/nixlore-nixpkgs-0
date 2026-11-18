From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.huaweicloudsdk: 3.1.213 -> 3.1.222
Date: Wed, 18 Nov 2026 09:11:44 +0000
Message-ID: <589833.patch.241912640d99@nixpkgs.nixlore.dev>
In-Reply-To: <589833@nixpkgs.nixlore.dev>
References: <589833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589833/commits/241912640d999cfc18e431f367334e30a7068da2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huaweicloudsdk/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huaweicloudsdk/default.nix b/pkgs/development/python-modules/huaweicloudsdk/default.nix
index 19a315439d0b..409ef0b9ade0 100644
--- a/pkgs/development/python-modules/huaweicloudsdk/default.nix
+++ b/pkgs/development/python-modules/huaweicloudsdk/default.nix
@@ -11,14 +11,14 @@ let
     serviceName:
     buildPythonPackage (finalAttrs: {
       pname = "huaweicloudsdk${serviceName}";
-      version = "3.1.213";
+      version = "3.1.222";
       pyproject = true;
 
       src = fetchFromGitHub {
         owner = "huaweicloud";
         repo = "huaweicloud-sdk-python-v3";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-Bir0DWGN0xpfUfC9KMwu/kfzM8jWaqC7S6BUat49zEY=";
+        hash = "sha256-apFtfjlchWgv3lj1XBGjJ23PFT01tLZCUES7p+m49mQ=";
       };
 
       sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-${serviceName}";
@@ -116,6 +116,7 @@ in
   huaweicloudsdkdlf = buildHuaweiCloudSdkPackage "dlf";
   huaweicloudsdkdli = buildHuaweiCloudSdkPackage "dli";
   huaweicloudsdkdns = buildHuaweiCloudSdkPackage "dns";
+  huaweicloudsdkdoczip = buildHuaweiCloudSdkPackage "doczip";
   huaweicloudsdkdris = buildHuaweiCloudSdkPackage "dris";
   huaweicloudsdkdrs = buildHuaweiCloudSdkPackage "drs";
   huaweicloudsdkdsc = buildHuaweiCloudSdkPackage "dsc";
