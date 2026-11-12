From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mill-local: 0.5.0 -> 0.7.0
Date: Thu, 12 Nov 2026 07:07:10 +0000
Message-ID: <587052.patch.44e592ea98c2@nixpkgs.nixlore.dev>
In-Reply-To: <587052@nixpkgs.nixlore.dev>
References: <587052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587052/commits/44e592ea98c22bbcae9e22d3642974b4690a1da2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mill-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mill-local/default.nix b/pkgs/development/python-modules/mill-local/default.nix
index 7006bb79bc9d..8654f5ff62a4 100644
--- a/pkgs/development/python-modules/mill-local/default.nix
+++ b/pkgs/development/python-modules/mill-local/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "mill-local";
-  version = "0.5.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyMillLocal";
     tag = version;
-    hash = "sha256-t6nZ6KXX5GFIcdNIXyFxYtSjOuuUJmCekaBITNgcIkU=";
+    hash = "sha256-KlytsnjzeWJGF2k+vBhj75AMNxTfCiboF/xV7ROzSRs=";
   };
 
   buildInputs = [ setuptools_80 ];
