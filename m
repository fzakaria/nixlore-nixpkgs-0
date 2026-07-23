From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.idapro: 0.0.9 -> 0.0.10
Date: Thu, 23 Jul 2026 18:10:41 +0000
Message-ID: <544946.patch.b99f355eb391@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/b99f355eb391e239c6ca17f0d73c6d8c29652d84
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/idapro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/idapro/default.nix b/pkgs/development/python-modules/idapro/default.nix
index 76f5c11b1004..59d59eee0d47 100644
--- a/pkgs/development/python-modules/idapro/default.nix
+++ b/pkgs/development/python-modules/idapro/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "idapro";
-  version = "0.0.9";
+  version = "0.0.10";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-igQ6ic5QdTPlAuj2WBpPtYut4l6PpgSVRbeexjZ5LjU=";
+    hash = "sha256-QXwDxGBdGEF+Rw9qdI45eznW1YKevTu97dkv9bkJLRE=";
   };
 
   build-system = [ setuptools ];
