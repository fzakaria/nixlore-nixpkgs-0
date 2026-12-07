From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyg-lib: 0.9.0 -> 0.10.0
Date: Mon, 07 Dec 2026 23:42:06 +0000
Message-ID: <599006.patch.88ca4b66b324@nixpkgs.nixlore.dev>
In-Reply-To: <599006@nixpkgs.nixlore.dev>
References: <599006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599006/commits/88ca4b66b3242b11a3b72dbb91ae06f4bd4d093f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyg-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyg-lib/default.nix b/pkgs/development/python-modules/pyg-lib/default.nix
index 49fa16a62abf..5cc6068aa73e 100644
--- a/pkgs/development/python-modules/pyg-lib/default.nix
+++ b/pkgs/development/python-modules/pyg-lib/default.nix
@@ -18,7 +18,7 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "pyg-lib";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -26,7 +26,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "pyg-lib";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-ZqJ5raXdTkqftUi1wKyc20UPVn2Eyo/cf87K2N1Pt3k=";
+    hash = "sha256-aPCKb067RVJBUs8DnHqpC5j15BTGIC7knAj+LZypFTo=";
   };
 
   build-system = [
