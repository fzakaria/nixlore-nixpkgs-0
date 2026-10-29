From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.idapro: 0.0.10 -> 0.0.12
Date: Thu, 29 Oct 2026 09:52:08 +0000
Message-ID: <580440.patch.79d44ee8a272@nixpkgs.nixlore.dev>
In-Reply-To: <580440@nixpkgs.nixlore.dev>
References: <580440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580440/commits/79d44ee8a27263bcf7039bf4ab9015455a502798
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/idapro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/idapro/default.nix b/pkgs/development/python-modules/idapro/default.nix
index 59d59eee0d47..fb6dece8b7c8 100644
--- a/pkgs/development/python-modules/idapro/default.nix
+++ b/pkgs/development/python-modules/idapro/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "idapro";
-  version = "0.0.10";
+  version = "0.0.12";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-QXwDxGBdGEF+Rw9qdI45eznW1YKevTu97dkv9bkJLRE=";
+    hash = "sha256-1vEdUSamuat/AWVzxnSjtapFzzhYn4s9GyhMHI/M1p8=";
   };
 
   build-system = [ setuptools ];
