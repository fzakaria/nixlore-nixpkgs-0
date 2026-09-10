From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyg-lib: 0.8.0 -> 0.9.0
Date: Thu, 10 Sep 2026 12:32:36 +0000
Message-ID: <561902.patch.1219ed420d5f@nixpkgs.nixlore.dev>
In-Reply-To: <561902@nixpkgs.nixlore.dev>
References: <561902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561902/commits/1219ed420d5fde32dcc9c6fea3650bf7f574629e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyg-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyg-lib/default.nix b/pkgs/development/python-modules/pyg-lib/default.nix
index f843597a288c..370eaad1068b 100644
--- a/pkgs/development/python-modules/pyg-lib/default.nix
+++ b/pkgs/development/python-modules/pyg-lib/default.nix
@@ -18,7 +18,7 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "pyg-lib";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "pyg-lib";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-ZbvsA3Rtk+px/TPffdULADE+RnXkSQOSsqjSbZCsSwk=";
+    hash = "sha256-ZqJ5raXdTkqftUi1wKyc20UPVn2Eyo/cf87K2N1Pt3k=";
   };
 
   build-system = [
