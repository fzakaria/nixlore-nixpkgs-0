From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_tcxfile:_1.0.1_=E2=86=92_1.0.4?=
Date: Tue, 01 Dec 2026 17:30:21 +0000
Message-ID: <596197.patch.34df8a86a746@nixpkgs.nixlore.dev>
In-Reply-To: <596197@nixpkgs.nixlore.dev>
References: <596197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596197/commits/34df8a86a746fa8d83ad2dd994eb6e3d4c82f4db
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tcxfile/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tcxfile/default.nix b/pkgs/development/python-modules/tcxfile/default.nix
index 2ece880dd4cb..14e093e6c871 100644
--- a/pkgs/development/python-modules/tcxfile/default.nix
+++ b/pkgs/development/python-modules/tcxfile/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "tcxfile";
-  version = "1.0.1";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tcgoetz";
     repo = "tcx";
-    tag = version;
-    hash = "sha256-d1KSeLlaoyXFU8v+8cKu1+2dU2ywvpWqsHBddo/aBC4=";
+    tag = "v${version}";
+    hash = "sha256-r95EjUoUcZlOXn/wCbo4YKd3JjlVOLUn8iZcs/Dq40s=";
   };
 
   build-system = [
