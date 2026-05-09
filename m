From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-radix: 1.1.0 -> ersion/1.0.1
Date: Sat, 09 May 2026 08:53:54 +0000
Message-ID: <518326.patch.333cdfacacbc@nixpkgs.nixlore.dev>
In-Reply-To: <518326@nixpkgs.nixlore.dev>
References: <518326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518326/commits/333cdfacacbc3e82fa71cc49a70a753f64044cac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-radix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-radix/default.nix b/pkgs/development/python-modules/py-radix/default.nix
index 38b985db4ce2..7eccef345c74 100644
--- a/pkgs/development/python-modules/py-radix/default.nix
+++ b/pkgs/development/python-modules/py-radix/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-radix";
-  version = "1.1.0";
+  version = "ersion/1.0.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mjschultz";
     repo = "py-radix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-++QuZEwOHKjOsIbwLmDy30PvyG0Xe29l45PvOF+YWYw=";
+    hash = "sha256-+ub8wPjQVMc1fw57dF0ACVU0PPyMKtypbALydcXtEmc=";
   };
 
   pythonImportsCheck = [ "radix" ];
