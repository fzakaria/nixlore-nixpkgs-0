From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hgvs: 1.5.7 -> 2.0.0a0
Date: Sat, 14 Nov 2026 13:43:19 +0000
Message-ID: <588175.patch.38ecb4f75566@nixpkgs.nixlore.dev>
In-Reply-To: <588175@nixpkgs.nixlore.dev>
References: <588175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588175/commits/38ecb4f75566e25adb600f51bffe6e03e02279d9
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
