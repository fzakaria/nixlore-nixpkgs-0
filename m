From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyhanko-certvalidator: 0.31.4 -> 0.33.0
Date: Thu, 10 Sep 2026 19:05:39 +0000
Message-ID: <561974.patch.03c49c98c800@nixpkgs.nixlore.dev>
In-Reply-To: <561974@nixpkgs.nixlore.dev>
References: <561974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561974/commits/03c49c98c8009e32ce3c0966d1b7615d16e14367
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhanko-certvalidator/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
index cbf2b8401e2b..a59cbf646ed7 100644
--- a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
+++ b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "pyhanko-certvalidator";
-  version = "0.31.4";
+  version = "0.33.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "pyhanko";
     tag = "pyhanko-certvalidator/v${version}";
-    hash = "sha256-PyCVebWLtDeYFDxAE2mZ8tGaVQF60czU8ZyVbSyVONo=";
+    hash = "sha256-od9t6OmCYQ+j5HGTPa44VxNqTgT1S53VTBhjqD5/Ynw=";
   };
 
   sourceRoot = "${src.name}/pkgs/pyhanko-certvalidator";
