From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unsloth-zoo: 2026.11.4 -> 2026.11.12
Date: Thu, 26 Nov 2026 11:58:59 +0000
Message-ID: <593589.patch.eba108bf02c2@nixpkgs.nixlore.dev>
In-Reply-To: <593589@nixpkgs.nixlore.dev>
References: <593589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593589/commits/eba108bf02c24ce8d46e87d1424566da947207f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unsloth-zoo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
index 1abe585106c8..db5c8fb7bef4 100644
--- a/pkgs/development/python-modules/unsloth-zoo/default.nix
+++ b/pkgs/development/python-modules/unsloth-zoo/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unsloth-zoo";
-  version = "2026.11.4";
+  version = "2026.11.12";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     pname = "unsloth_zoo";
     inherit (finalAttrs) version;
-    hash = "sha256-aEvI3+b1Drv1iXwIQnrJxeVTWxv5J3l0pK85PPMOmJ4=";
+    hash = "sha256-GPDfzO9q/sQETMRA4orRPlvqOOhtX5Q3pxhUG4OMEDc=";
   };
 
   postPatch = ''
