From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arashi: 25.08.3 -> 25.09
Date: Fri, 12 Sep 2025 01:45:38 +0000
Message-ID: <442251.patch.d49a9b70140c@nixpkgs.nixlore.dev>
In-Reply-To: <442251@nixpkgs.nixlore.dev>
References: <442251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442251/commits/d49a9b70140cf401d09161f64ae8bd24e204f642
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arashi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arashi/package.nix b/pkgs/by-name/ar/arashi/package.nix
index 2b0cb388db49..cfa941014bdd 100644
--- a/pkgs/by-name/ar/arashi/package.nix
+++ b/pkgs/by-name/ar/arashi/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arashi";
-  version = "25.08.3";
+  version = "25.09";
 
   src = fetchFromGitHub {
     owner = "0hStormy";
     repo = "Arashi";
     tag = finalAttrs.version;
-    hash = "sha256-wmYsAfgdwn6ZLF70avNmjoU5VZNBZdV7dPSe8ycNdHE=";
+    hash = "sha256-qSr6wj+O6ieWxgKQxmUz7I3De9MOF5cq0I5DpD8+tug=";
   };
 
   installPhase = ''
