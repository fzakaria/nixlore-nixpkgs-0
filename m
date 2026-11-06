From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eslint_d: 15.0.3 -> 15.1.0
Date: Fri, 06 Nov 2026 04:03:53 +0000
Message-ID: <583858.patch.8d7f7ac06abf@nixpkgs.nixlore.dev>
In-Reply-To: <583858@nixpkgs.nixlore.dev>
References: <583858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583858/commits/8d7f7ac06abf427eac94dc68c9fef3d4d11a8065
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/eslint_d/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/eslint_d/package.nix b/pkgs/by-name/es/eslint_d/package.nix
index 7f42eccaac65..db5d771a60a0 100644
--- a/pkgs/by-name/es/eslint_d/package.nix
+++ b/pkgs/by-name/es/eslint_d/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "eslint_d";
-  version = "15.0.3";
+  version = "15.1.0";
 
   src = fetchFromGitHub {
     owner = "mantoni";
     repo = "eslint_d.js";
     rev = "v${version}";
-    hash = "sha256-pcwU4WB1aIHYV50DMbuobsh3dQm+IJ6ByMUz4zvnwHE=";
+    hash = "sha256-PHprTzShYWqMAW/oaqgX5T4eiA3/wh+aZ3YSQfCY2Cg=";
   };
 
-  npmDepsHash = "sha256-R1hv7sRZrDLDK05LvxyvuYCsugBM3c4pyZsqYlA7vd4=";
+  npmDepsHash = "sha256-XdNPxKw9d9udHRsELrrjaq0iUxWYnDh7XpWFa8O46yg=";
 
   dontNpmBuild = true;
 
