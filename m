From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.docplex: 2.31.254 -> 2.32.264
Date: Mon, 06 Apr 2026 07:22:43 +0000
Message-ID: <507197.patch.6854f2b219e8@nixpkgs.nixlore.dev>
In-Reply-To: <507197@nixpkgs.nixlore.dev>
References: <507197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507197/commits/6854f2b219e87fb7e00fb2ea377e59a4c5acff28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docplex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docplex/default.nix b/pkgs/development/python-modules/docplex/default.nix
index 30af5f3b3ba0..ef94e75fa8e1 100644
--- a/pkgs/development/python-modules/docplex/default.nix
+++ b/pkgs/development/python-modules/docplex/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "docplex";
-  version = "2.31.254";
+  version = "2.32.264";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LGMpeN3r9/xIzLhGwtWrTrXs0CUMDGEmspu6vVNpwEY=";
+    hash = "sha256-Tisps1WecCvP4SxnR0KMdSsMOaUIqBrd8F7aqza3a9g=";
   };
 
   postPatch = ''
