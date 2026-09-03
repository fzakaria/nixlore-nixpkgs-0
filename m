From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyzx: 0.10.5 -> 0.10.6
Date: Thu, 03 Sep 2026 00:07:02 +0000
Message-ID: <559329.patch.661c262a0aaf@nixpkgs.nixlore.dev>
In-Reply-To: <559329@nixpkgs.nixlore.dev>
References: <559329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559329/commits/661c262a0aaffc83791670dd53fdd70d4d2650e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzx/default.nix b/pkgs/development/python-modules/pyzx/default.nix
index d1c1ae49ed86..cbf319add6e4 100644
--- a/pkgs/development/python-modules/pyzx/default.nix
+++ b/pkgs/development/python-modules/pyzx/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pyzx";
-  version = "0.10.5";
+  version = "0.10.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zxcalc";
     repo = "pyzx";
     tag = "v${version}";
-    hash = "sha256-NsA+txVj938sk10DEZIsN2Rveo0z6PIioWPHQ3+AIuA=";
+    hash = "sha256-JzIfIzVG0QSgt3eWTHCY1bkZSRr91fVtOt2kV+GvxOA=";
   };
 
   build-system = [ setuptools ];
