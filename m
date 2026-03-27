From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.s3fs: 2026.1.0 -> 2026.3.0
Date: Fri, 27 Mar 2026 18:40:48 +0000
Message-ID: <504196.patch.56395b7c50b5@nixpkgs.nixlore.dev>
In-Reply-To: <504196@nixpkgs.nixlore.dev>
References: <504196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504196/commits/56395b7c50b522891b0f7a43cfbc6c67eafa82d2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fsspec/s3fs/compare/2026.1.0...2026.3.0

Changelog: https://github.com/fsspec/s3fs/blob/2026.3.0/docs/source/changelog.rst
---
 pkgs/development/python-modules/s3fs/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/s3fs/default.nix b/pkgs/development/python-modules/s3fs/default.nix
index 63e91a184f73..d3cc520cf32a 100644
--- a/pkgs/development/python-modules/s3fs/default.nix
+++ b/pkgs/development/python-modules/s3fs/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "s3fs";
-  version = "2026.1.0";
+  version = "2026.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fsspec";
     repo = "s3fs";
     tag = version;
-    hash = "sha256-wkcDViE2Vr1fFMMFz3o7ewlI5UvVnWV7jIa9Es8d9Do=";
+    hash = "sha256-CWZHu9PXW/YZosCVtnCJ4T6eQCmrdFcP0vkoGr+RAhM=";
   };
 
   build-system = [
@@ -61,6 +61,7 @@ buildPythonPackage rec {
   disabledTests = [
     # require network access
     "test_async_close"
+    "test_session_close"
   ];
 
   __darwinAllowLocalNetworking = true;
