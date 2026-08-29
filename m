From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.huaweicloudsdkcore: 3.1.211 -> 3.1.212
Date: Sat, 29 Aug 2026 10:44:40 +0000
Message-ID: <557661.patch.3d7bad0eaea1@nixpkgs.nixlore.dev>
In-Reply-To: <557661@nixpkgs.nixlore.dev>
References: <557661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557661/commits/3d7bad0eaea1ee9dd6001e8181b9a80be05545ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huaweicloud/huaweicloud-sdk-python-v3/compare/v3.1.211...v3.1.212

Changelog: https://github.com/huaweicloud/huaweicloud-sdk-python-v3/releases/tag/v3.1.212
---
 .../development/python-modules/huaweicloudsdkcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huaweicloudsdkcore/default.nix b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
index fefd403cfd71..636efd13d541 100644
--- a/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
+++ b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huaweicloudsdkcore";
-  version = "3.1.211";
+  version = "3.1.212";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huaweicloud";
     repo = "huaweicloud-sdk-python-v3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UcuWHYMnsgxMbB/RcBZkZYbRzZYEPP8Q8Ccur7iWrZk=";
+    hash = "sha256-/JqI+0KYcBx8nJ+6TkNWNGCrZM5W7YxFAX+Mrg62fas=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-core";
