From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peazip: 11.4.0 -> 11.5.0
Date: Sat, 05 Dec 2026 08:38:53 +0000
Message-ID: <597848.patch.7033e943d57e@nixpkgs.nixlore.dev>
In-Reply-To: <597848@nixpkgs.nixlore.dev>
References: <597848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597848/commits/7033e943d57e30121d8b3207b273520366dcf5cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peazip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 9d689f46d949..6392b64594c0 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "peazip";
-  version = "11.4.0";
+  version = "11.5.0";
 
   src = fetchFromGitHub {
     owner = "peazip";
     repo = "peazip";
     rev = finalAttrs.version;
-    hash = "sha256-PC5dD+/f598911FgxlftXH7FLpYaI0sjuQYpIyneYHs=";
+    hash = "sha256-00zHZWYVP2j9QP8xGtwMmuKRCjscxeTjjF4RSWyBfic=";
   };
   sourceRoot = "${finalAttrs.src.name}/peazip-sources";
 
