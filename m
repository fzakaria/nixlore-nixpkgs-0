From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metadata-cleaner: 4.0.0 -> 4.0.1
Date: Wed, 05 Aug 2026 00:27:18 +0000
Message-ID: <549348.patch.9eca3d878e46@nixpkgs.nixlore.dev>
In-Reply-To: <549348@nixpkgs.nixlore.dev>
References: <549348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549348/commits/9eca3d878e463be3ffcb2d5513a1b04e521a9128
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/metadatacleaner/metadatacleaner/-/compare/v4.0.0...4.0.1

Changelog: https://gitlab.com/metadatacleaner/metadatacleaner/-/releases/v4.0.1
---
 pkgs/by-name/me/metadata-cleaner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metadata-cleaner/package.nix b/pkgs/by-name/me/metadata-cleaner/package.nix
index ddb41c76614d..9d77ab13525b 100644
--- a/pkgs/by-name/me/metadata-cleaner/package.nix
+++ b/pkgs/by-name/me/metadata-cleaner/package.nix
@@ -19,14 +19,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "metadata-cleaner";
-  version = "4.0.0";
+  version = "4.0.1";
   pyproject = false;
 
   src = fetchFromGitLab {
     owner = "metadatacleaner";
     repo = "metadatacleaner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9e8uH//FtufYUsvule3JirkeHTjDMebruZ3bAYyDVWY=";
+    hash = "sha256-A8muBAHJUgSjksBWL/wr8WgJFUYyUOj+DE6mmHaKB0E=";
   };
 
   nativeBuildInputs = [
