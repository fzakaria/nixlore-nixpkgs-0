From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202606081 -> 0.1.202606091
Date: Wed, 10 Jun 2026 16:41:06 +0000
Message-ID: <530422.patch.cee0cf5bdd3a@nixpkgs.nixlore.dev>
In-Reply-To: <530422@nixpkgs.nixlore.dev>
References: <530422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530422/commits/cee0cf5bdd3ac39f0c738fa2e66c92bfbe14f973
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202606081...v0.1.202606091

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202606091
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index a56e9144c04d..9a6f00940a20 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202606081";
+  version = "0.1.202606091";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HSbPchHp31UCv/XPWfzlrYq3BBzFvm+S++IzRurFj5U=";
+    hash = "sha256-y59bu/zvuhsnCEyABnCN0MJMPTAMXPC1CzrPQajT7lk=";
   };
 
   __darwinAllowLocalNetworking = true;
