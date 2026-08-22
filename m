From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.huaweicloudsdkcore: 3.1.210 -> 3.1.211
Date: Sat, 22 Aug 2026 08:47:38 +0000
Message-ID: <555332.patch.d7aa670394c2@nixpkgs.nixlore.dev>
In-Reply-To: <555332@nixpkgs.nixlore.dev>
References: <555332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555332/commits/d7aa670394c23ce4cf4facb76f2541ef8c6a69a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huaweicloud/huaweicloud-sdk-python-v3/compare/v3.1.210...v3.1.211

Changelog: https://github.com/huaweicloud/huaweicloud-sdk-python-v3/releases/tag/v3.1.211
---
 .../development/python-modules/huaweicloudsdkcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huaweicloudsdkcore/default.nix b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
index ef089ae6ebda..fefd403cfd71 100644
--- a/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
+++ b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huaweicloudsdkcore";
-  version = "3.1.210";
+  version = "3.1.211";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huaweicloud";
     repo = "huaweicloud-sdk-python-v3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F8qJVDuGM1YD4dmdcaRaDGHkGbV/w6onAQ8dbvS8hrk=";
+    hash = "sha256-UcuWHYMnsgxMbB/RcBZkZYbRzZYEPP8Q8Ccur7iWrZk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-core";
