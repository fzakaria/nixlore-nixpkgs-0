From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rendercv-fonts: 0.4.0 -> 0.5.1
Date: Wed, 10 Dec 2025 19:55:50 +0000
Message-ID: <469691.patch.0a87a0b639ac@nixpkgs.nixlore.dev>
In-Reply-To: <469691@nixpkgs.nixlore.dev>
References: <469691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469691/commits/0a87a0b639acd4089cff450b56250b5941864bf4
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rendercv-fonts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rendercv-fonts/default.nix b/pkgs/development/python-modules/rendercv-fonts/default.nix
index 570aeb766933..798262ffe6b7 100644
--- a/pkgs/development/python-modules/rendercv-fonts/default.nix
+++ b/pkgs/development/python-modules/rendercv-fonts/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "rendercv-fonts";
-  version = "0.4.0";
+  version = "0.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "rendercv";
     repo = "rendercv-fonts";
     tag = "v${version}";
-    hash = "sha256-fQ9iNN3hRCrhut+1F6q3dJEWoKUQyPol0/SyTPUPK1c=";
+    hash = "sha256-rwMiDoa/93FY3DFDxzR3sPyB8tCJzOnNbMZq8mBcx7M=";
   };
 
   build-system = [ hatchling ];
