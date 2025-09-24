From: "lgbishop" <lachlan.bishop@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pychess: 1.0.6 -> 1.1.0
Date: Wed, 24 Sep 2025 16:24:28 +0000
Message-ID: <445829.patch.5a7076c92028@nixpkgs.nixlore.dev>
In-Reply-To: <445829@nixpkgs.nixlore.dev>
References: <445829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445829/commits/5a7076c9202809be3d212e24624350af34d57718
X-GitHub-Login: lgbishop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pychess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
index e9a94e476ca5..0b541b6987dc 100644
--- a/pkgs/by-name/py/pychess/package.nix
+++ b/pkgs/by-name/py/pychess/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pychess";
-  version = "1.0.6";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pychess";
     repo = "pychess";
     rev = version;
-    hash = "sha256-1FJgwdZTyyZBswXFnUowSXlEXzL86C4uK2qDdseqzLs=";
+    hash = "sha256-MSz5RiPpmlySjljhDlkvXtO6t3UO58zx+uGsV9R6F1A=";
   };
 
   nativeBuildInputs = [
