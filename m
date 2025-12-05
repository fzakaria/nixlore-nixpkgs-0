From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holidays: 0.89 -> 0.92
Date: Fri, 05 Dec 2025 22:41:23 +0000
Message-ID: <468245.patch.cdd36f04921a@nixpkgs.nixlore.dev>
In-Reply-To: <468245@nixpkgs.nixlore.dev>
References: <468245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468245/commits/cdd36f04921a81e53f626b17c901f59a3c32c1d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index db4da8a1c994..506a52c4d76b 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "holidays";
-  version = "0.89";
+  version = "0.92";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "python-holidays";
     tag = "v${version}";
-    hash = "sha256-g7f0364Xxz+jTjgA8y0nEPbzNalQdMLdwoBZ2odq1W0=";
+    hash = "sha256-XrewDEewB+qGH17v+E6w2ECyN2nZXWDb3SAe0ua2DbA=";
   };
 
   build-system = [
