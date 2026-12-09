From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202612081 -> 0.1.202612091
Date: Wed, 09 Dec 2026 07:33:04 +0000
Message-ID: <599719.patch.98f9345bfedc@nixpkgs.nixlore.dev>
In-Reply-To: <599719@nixpkgs.nixlore.dev>
References: <599719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599719/commits/98f9345bfedc3bee8a00b9912d2ba725a0299166
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612081...v0.1.202612091

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612091
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index c6edf443b4e9..e4ae727a48d5 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612081";
+  version = "0.1.202612091";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b2nVDp6lpYPVCU7wcrx3s7ZKQ+himSHDMvtqBzfr1tY=";
+    hash = "sha256-5D6aVJbAz7RorpQpyEisf2hGhJCUrVzTh/XBxr1HjT0=";
   };
 
   __darwinAllowLocalNetworking = true;
