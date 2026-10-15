From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.mcdreforged: 2.15.7 -> 2.16.0
Date: Thu, 15 Oct 2026 07:21:23 +0000
Message-ID: <574315.patch.4592b108487c@nixpkgs.nixlore.dev>
In-Reply-To: <574315@nixpkgs.nixlore.dev>
References: <574315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574315/commits/4592b108487c60b774523a967599223bbd43bf28
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
