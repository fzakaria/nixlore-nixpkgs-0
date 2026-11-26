From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hgvs: 1.5.7 -> 2.0.0a0
Date: Thu, 26 Nov 2026 10:07:00 +0000
Message-ID: <593532.patch.c6520954c261@nixpkgs.nixlore.dev>
In-Reply-To: <593532@nixpkgs.nixlore.dev>
References: <593532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593532/commits/c6520954c2610a42804499eb94817dad1728fb9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hgvs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hgvs/default.nix b/pkgs/development/python-modules/hgvs/default.nix
index ca164ea04370..38c8a5a23118 100644
--- a/pkgs/development/python-modules/hgvs/default.nix
+++ b/pkgs/development/python-modules/hgvs/default.nix
@@ -16,14 +16,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "hgvs";
-  version = "1.5.7";
+  version = "2.0.0a0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "biocommons";
     repo = "hgvs";
     tag = finalAttrs.version;
-    hash = "sha256-vW/gsLDq2wbvqa3535WLPy/qbSEIhXS/3tBU2CHy4P8=";
+    hash = "sha256-WM/023sNzcn+mwaL3POdfSJ/pkscXNDwZ9NyU0doTd0=";
   };
 
   build-system = [
