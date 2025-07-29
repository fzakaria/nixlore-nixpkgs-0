From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: 1.5.34 -> 1.5.35
Date: Tue, 29 Jul 2025 05:23:24 +0000
Message-ID: <429269.patch.2b1839cf808f@nixpkgs.nixlore.dev>
In-Reply-To: <429269@nixpkgs.nixlore.dev>
References: <429269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429269/commits/2b1839cf808f7970763c795c49e9672d6080389c
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TandoorRecipes/recipes/releases/tag/1.5.35
Diff: https://github.com/TandoorRecipes/recipes/compare/1.5.34...1.5.35
---
 pkgs/by-name/ta/tandoor-recipes/common.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tandoor-recipes/common.nix b/pkgs/by-name/ta/tandoor-recipes/common.nix
index 2d9f980fdda9..ad73275243ac 100644
--- a/pkgs/by-name/ta/tandoor-recipes/common.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/common.nix
@@ -1,15 +1,15 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "1.5.34";
+  version = "1.5.35";
 
   src = fetchFromGitHub {
     owner = "TandoorRecipes";
     repo = "recipes";
     rev = version;
-    hash = "sha256-PnC1Z4UtHqfQOenNIQpxcRysD4Hpb/WfjDe0OZP/k+0=";
+    hash = "sha256-pzujKBUNVILFrgsCWuYFvO48AYPbBpxS1im1dj7NpMw=";
   };
 
-  yarnHash = "sha256-IVCT1KUhShCXY5ocmOul7DMzTe6ULm32azFE8HES1vc=";
+  yarnHash = "sha256-P8TqHa5t3oWEYUQDD7VrGTWHJ3y68OhQa3YzQpceJgw=";
 
   meta = {
     homepage = "https://tandoor.dev/";
