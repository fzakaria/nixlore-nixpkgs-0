From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daktari: 0.0.357 -> 0.0.360
Date: Wed, 14 Oct 2026 06:09:25 +0000
Message-ID: <573906.patch.1595b4578700@nixpkgs.nixlore.dev>
In-Reply-To: <573906@nixpkgs.nixlore.dev>
References: <573906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573906/commits/1595b4578700c05c075ce68b7f1bcaf85813a327
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daktari/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daktari/package.nix b/pkgs/by-name/da/daktari/package.nix
index 683cac0b5007..a61c7d925ba1 100644
--- a/pkgs/by-name/da/daktari/package.nix
+++ b/pkgs/by-name/da/daktari/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "daktari";
-  version = "0.0.357";
+  version = "0.0.360";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "genio-learn";
     repo = "daktari";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MlEzs2DN9IoOuJP03bZyMkhSJfgVWb//FkJenFlFmwk=";
+    hash = "sha256-edzX0cOnfPNdhwgBHYvGHKdfp3hGhvM3PlZQEOf9gKI=";
   };
 
   patches = [ ./optional-pyclip.patch ];
