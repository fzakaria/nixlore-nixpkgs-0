From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2025-12-24 -> 0-unstable-2026-01-11
Date: Tue, 13 Jan 2026 10:35:18 +0000
Message-ID: <479633.patch.306cf7a0f215@nixpkgs.nixlore.dev>
In-Reply-To: <479633@nixpkgs.nixlore.dev>
References: <479633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479633/commits/306cf7a0f215c616c5d09509f3816c3f99cd6612
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e9e3f15fcd3b268eb4560ebb95833ba162b67170)
---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 382894ea6d2b..b176c8e7cd50 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -35,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2025-12-24";
+  version = "0-unstable-2026-01-11";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "5b4341996b2d22e549f0bc6f749b188e5014847f";
-    hash = "sha256-EVP8OoFqOySAhy02nQpc4CKYCV/rPW87pjMxb/IdBxM=";
+    rev = "7814b497850ce131dfbfff8bd48836c121c2b237";
+    hash = "sha256-MMIk1FF9GB4pPNDdeSAGMjqqbVybn67EVtzcEOVbRIg=";
   };
 
   postPatch = ''
