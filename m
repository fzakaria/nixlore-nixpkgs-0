From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.pysaunum: 0.5.0 -> 0.6.0
Date: Thu, 26 Mar 2026 03:02:37 +0000
Message-ID: <503577.patch.1ea14203528d@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/1ea14203528d3964d3c9d7c07a145cd3b9a8776c
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysaunum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysaunum/default.nix b/pkgs/development/python-modules/pysaunum/default.nix
index 9c97b665b580..b3b5c32ba3b6 100644
--- a/pkgs/development/python-modules/pysaunum/default.nix
+++ b/pkgs/development/python-modules/pysaunum/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysaunum";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pysaunum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0O/U79265YCr3iauVxXL0NRjVy7TZhlfUV3idfYa3fc=";
+    hash = "sha256-pyyiuBJ95bnhsM3X/jPdxepP/S0kx3MVJHwKUPXRBzM=";
   };
 
   build-system = [ setuptools ];
