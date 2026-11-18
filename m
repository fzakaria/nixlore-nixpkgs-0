From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.huaweicloudsdkcore: 3.1.213 -> 3.1.222
Date: Wed, 18 Nov 2026 09:11:43 +0000
Message-ID: <589833.patch.6cbb25ccdae7@nixpkgs.nixlore.dev>
In-Reply-To: <589833@nixpkgs.nixlore.dev>
References: <589833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589833/commits/6cbb25ccdae70861153c85a10a0ddb837f955aa6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huaweicloud/huaweicloud-sdk-python-v3/compare/v3.1.213...v3.1.222

Changelog: https://github.com/huaweicloud/huaweicloud-sdk-python-v3/releases/tag/v3.1.222
---
 .../development/python-modules/huaweicloudsdkcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huaweicloudsdkcore/default.nix b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
index 70238639aaaa..d48151cf0085 100644
--- a/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
+++ b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huaweicloudsdkcore";
-  version = "3.1.213";
+  version = "3.1.222";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huaweicloud";
     repo = "huaweicloud-sdk-python-v3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bir0DWGN0xpfUfC9KMwu/kfzM8jWaqC7S6BUat49zEY=";
+    hash = "sha256-apFtfjlchWgv3lj1XBGjJ23PFT01tLZCUES7p+m49mQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-core";
