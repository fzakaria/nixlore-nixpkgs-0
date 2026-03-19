From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_005/100]_cambalache:_0.99.3_=E2=86=92_1.0?=
Date: Thu, 19 Mar 2026 11:25:49 +0000
Message-ID: <501286.patch.4bfd8c768d4c@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/4bfd8c768d4c413e95336a44a694c90c435b2a72
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/jpu/cambalache/-/compare/0.99.3...1.0
---
 pkgs/by-name/ca/cambalache/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cambalache/package.nix b/pkgs/by-name/ca/cambalache/package.nix
index 8c998b3a3430..fff74a33add8 100644
--- a/pkgs/by-name/ca/cambalache/package.nix
+++ b/pkgs/by-name/ca/cambalache/package.nix
@@ -24,7 +24,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cambalache";
-  version = "0.99.3";
+  version = "1.0";
   pyproject = false;
 
   # Did not fetch submodule since it is only for tests we don't run.
@@ -33,7 +33,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "jpu";
     repo = "cambalache";
     tag = finalAttrs.version;
-    hash = "sha256-1X7fXYSIXoj8qhQLIfz2gMrCnNBZ7OJCeMykBSpnYD4=";
+    hash = "sha256-V1xiw6oGOlmLR1JOy82REIdoOTGfzXYMBJAAtjDJtfM=";
   };
 
   nativeBuildInputs = [
