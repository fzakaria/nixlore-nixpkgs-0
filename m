From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fava: fix build
Date: Wed, 25 Feb 2026 09:10:50 +0000
Message-ID: <493954.patch.84b9dbb9c928@nixpkgs.nixlore.dev>
In-Reply-To: <493954@nixpkgs.nixlore.dev>
References: <493954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493954/commits/84b9dbb9c928a78d97313e73798b14f86f165174
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has been merged but the patch hasn't been removed in the
(automatic?) updating of the package.
---
 pkgs/development/python-modules/fava/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
index 0c2db1d6bb9b..7f83827ad604 100644
--- a/pkgs/development/python-modules/fava/default.nix
+++ b/pkgs/development/python-modules/fava/default.nix
@@ -58,12 +58,6 @@ buildPythonPackage {
 
   patches = [
     ./dont-compile-frontend.patch
-    # https://github.com/beancount/fava/pull/2176
-    (fetchpatch2 {
-      name = "fix-have-excel-replacement.patch";
-      url = "https://github.com/beancount/fava/commit/36eba34495d189cd391fae0276aa1b6c94940203.patch?full_index=1";
-      hash = "sha256-XSkzygnq8eHkIcp1TT7J3NdcLCIwUxDoyipO4M9M3nE=";
-    })
   ];
 
   postPatch = ''
