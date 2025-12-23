From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ecpy: fix typo
Date: Tue, 23 Dec 2025 05:24:56 +0000
Message-ID: <473496.patch.50e3a6a95d22@nixpkgs.nixlore.dev>
In-Reply-To: <473496@nixpkgs.nixlore.dev>
References: <473496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473496/commits/50e3a6a95d22a18d540036886aa9cd6cf879dda0
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ecpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ecpy/default.nix b/pkgs/development/python-modules/ecpy/default.nix
index 16a859c39373..5d8c4e7ee25a 100644
--- a/pkgs/development/python-modules/ecpy/default.nix
+++ b/pkgs/development/python-modules/ecpy/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "ecpy" ];
 
   meta = {
-    description = "Pure Pyhton Elliptic Curve Library";
+    description = "Pure Python Elliptic Curve Library";
     homepage = "https://github.com/ubinity/ECPy";
     changelog = "https://github.com/cslashm/ECPy/releases/tag/${version}";
     license = lib.licenses.asl20;
