From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daktari: 0.0.355 -> 0.0.357
Date: Fri, 02 Oct 2026 23:58:27 +0000
Message-ID: <569621.patch.4d94b98a8351@nixpkgs.nixlore.dev>
In-Reply-To: <569621@nixpkgs.nixlore.dev>
References: <569621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569621/commits/4d94b98a835181181eae7f1465cfe6986c707d29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daktari/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daktari/package.nix b/pkgs/by-name/da/daktari/package.nix
index 714550cc035d..683cac0b5007 100644
--- a/pkgs/by-name/da/daktari/package.nix
+++ b/pkgs/by-name/da/daktari/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "daktari";
-  version = "0.0.355";
+  version = "0.0.357";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "genio-learn";
     repo = "daktari";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ewLbtJGzHlqaCfxAvmnWFOqxCPkxa6uGRBVmuTnhWAc=";
+    hash = "sha256-MlEzs2DN9IoOuJP03bZyMkhSJfgVWb//FkJenFlFmwk=";
   };
 
   patches = [ ./optional-pyclip.patch ];
