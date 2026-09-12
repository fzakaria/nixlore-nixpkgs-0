From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.siphash24: 1.8 -> 1.9
Date: Sat, 12 Sep 2026 00:26:14 +0000
Message-ID: <562429.patch.750440e2883d@nixpkgs.nixlore.dev>
In-Reply-To: <562429@nixpkgs.nixlore.dev>
References: <562429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562429/commits/750440e2883d8cf10aec45e2576c756511fc1dfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/siphash24/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/siphash24/default.nix b/pkgs/development/python-modules/siphash24/default.nix
index 28eddcdf9b9e..a765a44159ca 100644
--- a/pkgs/development/python-modules/siphash24/default.nix
+++ b/pkgs/development/python-modules/siphash24/default.nix
@@ -11,7 +11,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  version = "1.8";
+  version = "1.9";
   pname = "siphash24";
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "dnicolodi";
     repo = "python-siphash24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-51LgmB30MDTBRoZttIESopWMdrozvLFwlxYELmqu5UQ=";
+    hash = "sha256-V279CjIeSJvhgBYwbMAw8PaguLpCuYCec6fD8agFZTg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
