From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: 0.23.6 -> 0.23.7
Date: Fri, 15 Aug 2025 18:21:46 +0000
Message-ID: <434032.patch.f70bdf2d5fac@nixpkgs.nixlore.dev>
In-Reply-To: <434032@nixpkgs.nixlore.dev>
References: <434032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434032/commits/f70bdf2d5fac948a6d2fea0fc54842ffa0328874
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/FreeTubeApp/FreeTube/releases/tag/v0.23.7-beta
Diff:
https://github.com/FreeTubeApp/FreeTube/compare/v0.23.6-beta...v0.23.7-beta
---
 pkgs/by-name/fr/freetube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index 839113087450..f2b7d8ac8541 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "freetube";
-  version = "0.23.6";
+  version = "0.23.7";
 
   src = fetchFromGitHub {
     owner = "FreeTubeApp";
     repo = "FreeTube";
     tag = "v${finalAttrs.version}-beta";
-    hash = "sha256-Z1L45RHlmylfqKBY37PC5TQ3ubOgH0AHFGM7VkmtkZ0=";
+    hash = "sha256-252d80xCWBZnPHnRESxRqYzT40Gu/LLBbzXr2nIJW/I=";
   };
 
   # Darwin requires writable Electron dist
