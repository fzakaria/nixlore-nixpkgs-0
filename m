From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612031 -> 0.1.202612071
Date: Tue, 08 Dec 2026 07:51:26 +0000
Message-ID: <599107.patch.394f5cf297c4@nixpkgs.nixlore.dev>
In-Reply-To: <599107@nixpkgs.nixlore.dev>
References: <599107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599107/commits/394f5cf297c4d4831c1f754753eb5da3d66db49f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612031...v0.1.202612071

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612071
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 959bb8fff299..62f12ef48812 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612031";
+  version = "0.1.202612071";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bHqXrwj0uMXJT2/TFS/GM/vKaYETuHhyiorlRbXKQGE=";
+    hash = "sha256-8Un5Z0s/zSeCQGzSJ8TNbA1pSTQB0ICxnOis31ly2u4=";
   };
 
   __darwinAllowLocalNetworking = true;
