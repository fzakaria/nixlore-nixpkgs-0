From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stone: 3.5.2 -> 3.5.3
Date: Mon, 20 Jul 2026 10:08:02 +0000
Message-ID: <543791.patch.d398c58ef9f1@nixpkgs.nixlore.dev>
In-Reply-To: <543791@nixpkgs.nixlore.dev>
References: <543791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543791/commits/d398c58ef9f1f46c9ac59101dc8cfe5eea3d56ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stone/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/stone/default.nix b/pkgs/development/python-modules/stone/default.nix
index bc097a2b19e0..ba650dc71d13 100644
--- a/pkgs/development/python-modules/stone/default.nix
+++ b/pkgs/development/python-modules/stone/default.nix
@@ -5,7 +5,6 @@
   jinja2,
   mock,
   packaging,
-  ply,
   pytestCheckHook,
   setuptools,
   setuptools-scm,
@@ -13,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stone";
-  version = "3.5.2";
+  version = "3.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dropbox";
     repo = "stone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-05sAhyQx3IalHqNkSrJgRDJz85M331hF5Crc/gtP6jE=";
+    hash = "sha256-79CY4eJcsMrhJvRCdD3brwmPkl8kxLQbGIqxIA9UXPg=";
   };
 
   postPatch = ''
@@ -38,7 +37,6 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     jinja2
     packaging
-    ply
   ];
 
   nativeCheckInputs = [
