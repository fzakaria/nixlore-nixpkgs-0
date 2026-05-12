From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snappy-manifolds: 1.4 -> 1.9
Date: Tue, 12 May 2026 07:20:14 +0000
Message-ID: <519289.patch.5ecc5392ec1a@nixpkgs.nixlore.dev>
In-Reply-To: <519289@nixpkgs.nixlore.dev>
References: <519289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519289/commits/5ecc5392ec1a4628508800aa2120cdb75ce897a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snappy-manifolds/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snappy-manifolds/default.nix b/pkgs/development/python-modules/snappy-manifolds/default.nix
index 8136174762bc..d6193e27d93d 100644
--- a/pkgs/development/python-modules/snappy-manifolds/default.nix
+++ b/pkgs/development/python-modules/snappy-manifolds/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "snappy-manifolds";
-  version = "1.4";
+  version = "1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "3-manifolds";
     repo = "snappy_manifolds";
     tag = "${version}_as_released";
-    hash = "sha256-e+BoPvg0cuEqLq2f9ZPgqFMEYw7eeSEDkY42+l+kDCk=";
+    hash = "sha256-CDz95eHnnJQJ2dvTsOQ1V31QgGb5BgIH0uGc3dj2cAU=";
   };
 
   build-system = [ setuptools ];
