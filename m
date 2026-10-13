From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-core: 2.21.4 -> 2.21.5
Date: Tue, 13 Oct 2026 18:37:38 +0000
Message-ID: <573713.patch.09e1ab21f27b@nixpkgs.nixlore.dev>
In-Reply-To: <573713@nixpkgs.nixlore.dev>
References: <573713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573713/commits/09e1ab21f27b6c3b4d4d31dfa3e585e340808772
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ansible/ansible/blob/v2.21.5/changelogs/CHANGELOG-v2.21.rst
---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 9f65576b511d..50f1737704a5 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ansible-core";
-  version = "2.21.4";
+  version = "2.21.5";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     owner = "ansible";
     repo = "ansible";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lUm7xhvF0CU37fnunLyAG4FLpjwAgEoLEY1ztua2m4s=";
+    hash = "sha256-WOCOcsmtGbgS3u7ktCOn7FsVgGNy4JDfw5VJZocQ5/o=";
   };
 
   postPatch = ''
