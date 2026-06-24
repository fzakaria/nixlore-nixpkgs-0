From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fontconfig: add expat to propagatedBuildInputs
Date: Wed, 24 Jun 2026 16:41:25 +0000
Message-ID: <535006.patch.4f8ce2956739@nixpkgs.nixlore.dev>
In-Reply-To: <535006@nixpkgs.nixlore.dev>
References: <535006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535006/commits/4f8ce2956739046ff62cf58aa0dc3f16cbaa2244
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is listed in the pkg-config Requires, so it is needed.

(cherry picked from commit 55d225453e03f4e831f175ca64f62c680e6d2a34)
---
 pkgs/development/libraries/fontconfig/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index dee1e197dd6e..6441985fdfe0 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -41,12 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  buildInputs = [
-    expat
-  ];
-
   propagatedBuildInputs = [
     freetype
+    expat
   ];
 
   postPatch = ''
