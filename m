From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.197 -> 3.1.198
Date: Fri, 30 Oct 2026 08:23:44 +0000
Message-ID: <580829.patch.4b105b992870@nixpkgs.nixlore.dev>
In-Reply-To: <580829@nixpkgs.nixlore.dev>
References: <580829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580829/commits/4b105b99287025d4f1469ffbe7f580ef11d7dd6e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.197...3.1.198

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.198/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 1637c15770a6..f946d8400a82 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.197";
+  version = "3.1.198";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-jyo4PDnf/kSas9oyOjCAuUyIwJcyRciVxe4olqQAFsk=";
+    hash = "sha256-EPhCl0qFpyQNG3aghQnT9caU44u8YQJCBXmF5mEPoTI=";
   };
 
   build-system = [ setuptools ];
