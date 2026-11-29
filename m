From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mergecal: 0.6.1 -> 0.6.2
Date: Sun, 29 Nov 2026 14:24:03 +0000
Message-ID: <595056.patch.463764ce4e90@nixpkgs.nixlore.dev>
In-Reply-To: <595056@nixpkgs.nixlore.dev>
References: <595056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595056/commits/463764ce4e90607526a3f1d557896e04a4b38778
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c340c485b9492219156a89c842cdc63cf228587f)
---
 pkgs/development/python-modules/mergecal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mergecal/default.nix b/pkgs/development/python-modules/mergecal/default.nix
index d382c40afbbd..2169c6ff2161 100644
--- a/pkgs/development/python-modules/mergecal/default.nix
+++ b/pkgs/development/python-modules/mergecal/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mergecal";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mergecal";
     repo = "python-mergecal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HWUZ9MJJMTqDzCJiqt/q7YXDM9Sp9i1qcdBxheZyfrg=";
+    hash = "sha256-fCg6kVlPC6p0B2S/Ocx7S9yRq5CjpOoRzuXVn7stcFk=";
   };
 
   build-system = [ setuptools ];
