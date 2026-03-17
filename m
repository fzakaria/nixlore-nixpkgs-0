From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyporscheconnectapi: 0.2.6 -> 0.2.7
Date: Tue, 17 Mar 2026 18:52:00 +0000
Message-ID: <500796.patch.0e0ecc1940b8@nixpkgs.nixlore.dev>
In-Reply-To: <500796@nixpkgs.nixlore.dev>
References: <500796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500796/commits/0e0ecc1940b84193ff114f2f1ccf837a31bffc51
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/CJNE/pyporscheconnectapi/releases/tag/0.2.7
---
 .../python-modules/pyporscheconnectapi/default.nix          | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyporscheconnectapi/default.nix b/pkgs/development/python-modules/pyporscheconnectapi/default.nix
index 95bb88bb0ba0..e5bbb4868c16 100644
--- a/pkgs/development/python-modules/pyporscheconnectapi/default.nix
+++ b/pkgs/development/python-modules/pyporscheconnectapi/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiofiles,
   beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
@@ -10,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyporscheconnectapi";
-  version = "0.2.6";
+  version = "0.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CJNE";
     repo = "pyporscheconnectapi";
     tag = finalAttrs.version;
-    hash = "sha256-aiNCT1IYSXdlJfIoQsBnVn9FGHifkI8e35VCQGGAAZ0=";
+    hash = "sha256-c46XAWKf7LeQ9Nz1IumOIs/Z8DuCa2zaatBizFT+FMg=";
   };
 
   postPatch = ''
@@ -28,6 +29,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   dependencies = [
+    aiofiles
     beautifulsoup4
     httpx
     rich
