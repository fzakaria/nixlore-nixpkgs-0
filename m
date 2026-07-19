From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.idapro: 0.0.9 -> 0.0.10
Date: Sun, 19 Jul 2026 22:25:09 +0000
Message-ID: <543637.patch.22e483a1d9bc@nixpkgs.nixlore.dev>
In-Reply-To: <543637@nixpkgs.nixlore.dev>
References: <543637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543637/commits/22e483a1d9bc6b1c03b9f5fbb9ca036dfd1e5f83
X-GitHub-Login: r-ryantm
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
