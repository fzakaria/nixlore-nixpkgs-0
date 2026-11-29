From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carto: 1.2.0 -> 1.3.1
Date: Sun, 29 Nov 2026 01:10:32 +0000
Message-ID: <594824.patch.37e315ed3291@nixpkgs.nixlore.dev>
In-Reply-To: <594824@nixpkgs.nixlore.dev>
References: <594824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594824/commits/37e315ed3291baa1a0981ab96e05d92e0dd97ea1
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [carto repository](https://github.com/mapbox/carto) has been archived since the beginning of 2024, so switch to a [maintained fork](https://github.com/cartocss/carto).
This fork is being recommended by [OpenStreetMap Carto](https://github.com/openstreetmap-carto/openstreetmap-carto) (search for CartoCSS in the README). The README was updated with https://github.com/openstreetmap-carto/openstreetmap-carto/commit/34af2a9586914baa70ebe19de032a9804eddc787.
---
 pkgs/by-name/ca/carto/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/carto/package.nix b/pkgs/by-name/ca/carto/package.nix
index 193d5657318e..4a348f3798d2 100644
--- a/pkgs/by-name/ca/carto/package.nix
+++ b/pkgs/by-name/ca/carto/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "carto";
-  version = "1.2.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
-    owner = "mapbox";
+    owner = "cartocss";
     repo = "carto";
     rev = "v${version}";
-    hash = "sha256-TylMgb2EI52uFmVeMJiQltgNCSh6MutFwUjsYC7gfEA=";
+    hash = "sha256-IulYtdTwixaJ+wQi0rsxCsUVfzGbTv1dUSayqi1vOw0=";
   };
 
-  npmDepsHash = "sha256-8M9hze71bQWhyxcXeI/EOr0SQ+tx8Lb9LfvnGxYYo0A=";
+  npmDepsHash = "sha256-wJOE8ftFj24O/GHe84wLA7u1dWvELm64vGvlqX42Www=";
 
   dontNpmBuild = true;
 
