From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.huaweicloudsdkcore: 3.1.222 -> 3.1.223
Date: Wed, 25 Nov 2026 11:37:09 +0000
Message-ID: <593008.patch.e9204241d7da@nixpkgs.nixlore.dev>
In-Reply-To: <593008@nixpkgs.nixlore.dev>
References: <593008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593008/commits/e9204241d7da1d6216f7038378e4461d21c03f1a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huaweicloud/huaweicloud-sdk-python-v3/compare/v3.1.222...v3.1.223

Changelog: https://github.com/huaweicloud/huaweicloud-sdk-python-v3/releases/tag/v3.1.223
---
 .../development/python-modules/huaweicloudsdkcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huaweicloudsdkcore/default.nix b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
index d48151cf0085..eb16434fabef 100644
--- a/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
+++ b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huaweicloudsdkcore";
-  version = "3.1.222";
+  version = "3.1.223";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huaweicloud";
     repo = "huaweicloud-sdk-python-v3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-apFtfjlchWgv3lj1XBGjJ23PFT01tLZCUES7p+m49mQ=";
+    hash = "sha256-jAGdaJmWqFHMhoauDsYmaUj0N7t41oy1MpRzzqC2wBg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-core";
