From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pamqp: 5.0.0 -> 6.0.0
Date: Sun, 22 Nov 2026 23:13:44 +0000
Message-ID: <591900.patch.5a19f2e9ce0a@nixpkgs.nixlore.dev>
In-Reply-To: <591900@nixpkgs.nixlore.dev>
References: <591900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591900/commits/5a19f2e9ce0a10db0bbe4bfe70f05b6a54464e58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pamqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pamqp/default.nix b/pkgs/development/python-modules/pamqp/default.nix
index 6df918003737..67a52113d0d5 100644
--- a/pkgs/development/python-modules/pamqp/default.nix
+++ b/pkgs/development/python-modules/pamqp/default.nix
@@ -7,7 +7,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  version = "5.0.0";
+  version = "6.0.0";
   pname = "pamqp";
 
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "gmr";
     repo = "pamqp";
     tag = finalAttrs.version;
-    hash = "sha256-m/rzvDlk7j/SQ2XmXLj1nzSwP+LF3aeLHAUa9VtdgN8=";
+    hash = "sha256-A9WZIToWdc/iZzEtIh0wpI9bZOr7OSupyCjF5P4hhW8=";
   };
 
   build-system = [ hatchling ];
