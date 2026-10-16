From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.mcdreforged: 2.15.7 -> 2.16.0
Date: Fri, 16 Oct 2026 03:21:55 +0000
Message-ID: <574688.patch.1443708d7577@nixpkgs.nixlore.dev>
In-Reply-To: <574688@nixpkgs.nixlore.dev>
References: <574688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574688/commits/1443708d7577c44aaca020e49bbc2f6b425dc1df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4592b108487c60b774523a967599223bbd43bf28)
---
 pkgs/development/python-modules/mcdreforged/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
index 0187158c128d..217e9ac7e4eb 100644
--- a/pkgs/development/python-modules/mcdreforged/default.nix
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -12,23 +12,25 @@
   pathspec,
   prompt-toolkit,
   psutil,
+  pydantic,
   requests,
   resolvelib,
   ruamel-yaml,
   setuptools,
   typing-extensions,
+  wcwidth,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "mcdreforged";
-  version = "2.15.7";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MCDReforged";
     repo = "MCDReforged";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e1JrDh8Zio+TCVCVvH8tBE/tY5ja3Nr3dCQRJwRqYh4=";
+    hash = "sha256-D/g3mLXEAOYimSjNrAfM3mIyTZenbkLKmanhfmV1InI=";
   };
 
   build-system = [ setuptools ];
@@ -41,10 +43,12 @@ buildPythonPackage (finalAttrs: {
     pathspec
     prompt-toolkit
     psutil
+    pydantic
     requests
     resolvelib
     ruamel-yaml
     typing-extensions
+    wcwidth
   ];
 
   nativeCheckInputs = [
