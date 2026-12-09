From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612071 -> 0.1.202612081
Date: Wed, 09 Dec 2026 07:33:03 +0000
Message-ID: <599719.patch.4388773efa34@nixpkgs.nixlore.dev>
In-Reply-To: <599719@nixpkgs.nixlore.dev>
References: <599719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599719/commits/4388773efa34fd198c011b9da0ca10e59f24cf5c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612071...v0.1.202612081

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612081
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 62f12ef48812..c6edf443b4e9 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612071";
+  version = "0.1.202612081";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8Un5Z0s/zSeCQGzSJ8TNbA1pSTQB0ICxnOis31ly2u4=";
+    hash = "sha256-b2nVDp6lpYPVCU7wcrx3s7ZKQ+himSHDMvtqBzfr1tY=";
   };
 
   __darwinAllowLocalNetworking = true;
