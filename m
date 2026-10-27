From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.903 -> 2.25.904
Date: Tue, 27 Oct 2026 23:25:49 +0000
Message-ID: <579845.patch.e9a64eeca206@nixpkgs.nixlore.dev>
In-Reply-To: <579845@nixpkgs.nixlore.dev>
References: <579845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579845/commits/e9a64eeca206c63e07d27379754d2f9380f77271
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/urllib3.future/compare/2.25.903...2.25.904

Changelog: https://github.com/jawah/urllib3.future/blob/2.25.904/CHANGES.rst
---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index ebb3d969abf9..18f6af9be967 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.903";
+  version = "2.25.904";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-5GOXvGHDNJWbb5OwTtzRDogYlZmlD1XIEd5OTGHvMdw=";
+    hash = "sha256-ihNH2C6dd0t4UMOczFUAXfL8/4lPD+eiKBdUltIX5Co=";
   };
 
   postPatch = ''
