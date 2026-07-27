From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.iamdata: 0.1.202607251 -> 0.1.202607261
Date: Mon, 27 Jul 2026 21:19:19 +0000
Message-ID: <546438.patch.201776db8318@nixpkgs.nixlore.dev>
In-Reply-To: <546438@nixpkgs.nixlore.dev>
References: <546438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546438/commits/201776db8318b0f00022d0c7abcee42d379da629
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202607251...v0.1.202607261

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202607261
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 4f8b91a93b79..f34d7b3c3011 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202607251";
+  version = "0.1.202607261";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SlEFayQoWk5YCrjbtZViUyYOad407HwyS09+qdBK42o=";
+    hash = "sha256-Ouw1P7W/j17iqNftwlnlxmHAr0d6Dfea8rehGv3FeJs=";
   };
 
   __darwinAllowLocalNetworking = true;
