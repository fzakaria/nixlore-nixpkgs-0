From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tqdm: 4.67.0.20250809 -> 4.67.3.20260205
Date: Sun, 08 Feb 2026 22:27:57 +0000
Message-ID: <488511.patch.fbc9f4b521d8@nixpkgs.nixlore.dev>
In-Reply-To: <488511@nixpkgs.nixlore.dev>
References: <488511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488511/commits/fbc9f4b521d83d2200e82924ae8e66b1172e78d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tqdm/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/types-tqdm/default.nix b/pkgs/development/python-modules/types-tqdm/default.nix
index ec2a0e755d74..64abe4872ce9 100644
--- a/pkgs/development/python-modules/types-tqdm/default.nix
+++ b/pkgs/development/python-modules/types-tqdm/default.nix
@@ -6,15 +6,15 @@
   types-requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "types-tqdm";
-  version = "4.67.0.20250809";
+  version = "4.67.3.20260205";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tqdm";
-    inherit version;
-    hash = "sha256-Ar96uRJWCAucTGP58RtRnCe6r1Jxjl/auelgbaFo1QA=";
+    inherit (finalAttrs) version;
+    hash = "sha256-8wI2gtSqO7v5CMjGuzXzVpLTGUYNm70+ZG6IUvPdn4U=";
   };
 
   build-system = [ setuptools ];
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
