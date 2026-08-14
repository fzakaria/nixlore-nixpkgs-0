From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202608101 -> 0.1.202608141
Date: Fri, 14 Aug 2026 06:01:46 +0000
Message-ID: <552532.patch.a0c5b3ba7511@nixpkgs.nixlore.dev>
In-Reply-To: <552532@nixpkgs.nixlore.dev>
References: <552532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552532/commits/a0c5b3ba75119e1349ddfe01b0a8a8114567421a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202608101...v0.1.202608141

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202608141
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index f62b82ab1292..3b476132269c 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202608101";
+  version = "0.1.202608141";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vTKY+x9g5NscQFxqlMX3/aI9ZU9cneoA8zSGU0/V4Yk=";
+    hash = "sha256-wmoNWtJ8TZOdGQeCKJgRY9pRrNob4MBhVrMTNGv5iTg=";
   };
 
   __darwinAllowLocalNetworking = true;
