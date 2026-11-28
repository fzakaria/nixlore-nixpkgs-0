From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyinstrument: 5.1.3 -> 5.1.4
Date: Sat, 28 Nov 2026 21:23:49 +0000
Message-ID: <594728.patch.d2dd688e61ee@nixpkgs.nixlore.dev>
In-Reply-To: <594728@nixpkgs.nixlore.dev>
References: <594728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594728/commits/d2dd688e61ee35f6495e4ab617daca11ff28af59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinstrument/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstrument/default.nix b/pkgs/development/python-modules/pyinstrument/default.nix
index c3c5f3ccf435..808f79d04e12 100644
--- a/pkgs/development/python-modules/pyinstrument/default.nix
+++ b/pkgs/development/python-modules/pyinstrument/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyinstrument";
-  version = "5.1.3";
+  version = "5.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joerick";
     repo = "pyinstrument";
     tag = "v${version}";
-    hash = "sha256-eq1nclGpaBOW52UCzUeZHsq6GwMdkT2IU8RhnnuKirM=";
+    hash = "sha256-b4Xz+fF8fvyCWPHplq8N+5vaVu55hhgSunyEOv10rgk=";
   };
 
   nativeBuildInputs = [
